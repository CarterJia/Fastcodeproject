# Broadwell AVX2 exp 与 SiLU microkernel 设计

日期：2026-10-28。状态：用户已确认设计及数值标准；ECE006 验证待执行。

## 目标与范围

先设计共享 FP32 exp 模块，再构成 SiLU `x / (1 + exp(-x))`。
目标机器是 ECE006，Xeon E5-2640 v4 / Broadwell-EP，单线程，AVX2 + FMA，
16 个架构 YMM，每个 8 个 FP32。目标编译器 GCC 8.5，实际版本需记录。
本地机器为 Apple M2，只能进行标量验证和可用的交叉编译，不能提供目标性能结果。

本阶段是独立实验，不改动现有 Conv、C2f、共享 `silu_f32` 占位或根 Makefile。
不实现完整 Sigmoid/Softmax；共享是指数算法及内联实现的复用，不要求中间数组或函数调用。
在独立实验验证后，再单独决定生产集成。

## 已确定的选择

- 采用 `exp(-x)`；不改用 `exp(-abs(x))`。
- 指数近似使用范围缩减、五阶多项式、Horner 的五条依赖 FMA、指数恢复。
- u5 为主要候选，另提供同一算法的 u1、u2、u4，验证展开量效果，不预设 u5 最快。
- 完整 SiLU 直接计算 `x / denominator`，每个输出向量一条 VDIVPS。
- 显式 intrinsics，不依赖编译器自动向量化；不启用 fast-math。
- 有效输入为可读的连续 FP32 数组、独立且足够大的可写输出数组；不支持重叠。
  count=0 不访问内存并允许空指针；count>0 时指针必须有效。
- 支持非 32-byte 对齐地址及任意 count；不足 8 个元素的尾部用标量处理。
- 第一版由用户确认的数值标准：exp 快速路径 [-80,80] 内相对误差 <=1e-5；
  SiLU 满足 `abs(got-ref) <= 1e-5 + 1e-5*abs(ref)`，比较高精度独立数学参考。
- 正确性和主基准采用默认round-to-nearest浮点环境；读取报告MXCSR。
  主精度承诺要求FTZ/DAZ关闭；若驱动发现非默认设置则明确拒绝精度认证，不静默修改环境。
  修改舍入模式、FTZ/DAZ的实验不属于主精度承诺。

## 指数模块

对于有限 z in [-80,80]：

```
t = z * log2(e)
nf = round_to_nearest_even(t)  // 显式 ROUND，不依赖 MXCSR 的舍入模式
r = fnmadd(nf, ln2_hi, z)
r = fnmadd(nf, ln2_lo, r)
ni = truncate_to_int32(nf)     // nf 已经是浮点表示的整数
scale = reinterpret_float((ni + 127) << 23)
p = c5
p = fma(p, r, c4)
p = fma(p, r, c3)
p = fma(p, r, c2)
p = fma(p, r, c1)
p = fma(p, r, c0)
exp(z) ~= scale * p
```

`r` 约在 [-ln2/2, ln2/2]。在 [-80,80] 内 scale 为正常 FP32，不能将位构造直接推广到任意输入。
整数位操作必须在 unsigned/vector 语义下进行，避免 C 的负数有符号左移未定义行为。
`ln2_hi=0x1.62e4p-1f`，`ln2_lo=0x1.7f7d1cp-20f`，`log2e=0x1.715476p+0f`。

Builder 的系数选择：先使用 FP32 舍入的 1/i!，i=0..5；必须实测误差后才能接受。
若未达标，在同一五阶模型内使用可复现生成的拟合系数，记录生成方法、完整系数和误差。
禁止为通过测试静默放宽容差、缩小区间或增加阶数；这些变化需回到设计讨论。

设计阶段的可行性抽样：本地 Python 用 FP32 舍入和系统 fmaf 模拟上述计算，
在 [-80,80] 等距取40001点，初始Taylor系数的最大exp相对误差约3.2831e-6；
SiLU的最大 `abs(error)/(1e-5+1e-5*abs(ref))` 约0.05335。
这支持初始系数选择，不覆盖全部FP32/边界，不是ECE006 SIMD正确性验证或性能测量。

独立 exp 实验：不合快速区间的 8-lane 向量整组走标量 expf；scalar tail 同样处理。
exp 的 NaN/Inf/溢出/下溢采用标量 expf 值语义，不承诺 errno、浮点异常标志或 NaN payload。
单独 exp 恢复需要乘法；SiLU 可把乘法和加 1 融合为 `d=fma(scale,p,1)`。

## SiLU 组成及范围处理

快速路径：读 x，取负 z，得到 r/scale，计算 p；`d=fma(scale,p,1)`；重读 x；`y=x/d`。
若任一 lane 非有限或 x 不在 [-80,80]，第一版该 8-lane 向量整体使用标量处理。
先检查范围，再执行可能无效的整数转换和指数构造；安全性不能依赖最终 blend 掩盖错误。

标量范围外参考采用 double 精度分支稳定公式，避免大负输入 exp(-x) 溢出：
非负有限 x 用 `x/(1+exp(-x))`；负有限 x 用 `x*exp(x)/(1+exp(x))`。
这是范围外/尾部策略，快速 SIMD 路径仍为用户选择的 exp(-x)。
SiLU 特殊值约定：+Inf -> +Inf；-Inf -> -0；NaN -> NaN；+0/-0 保留符号。
不要求与框架在 -Inf 上逐位一致，测试应单独验证此已说明的数学极限约定。

## u5 寄存器与初始化

Horner 阶段的候选分配：ymm0..4 为 r，ymm5..9 为 scale，ymm10..14 为 p，ymm15 为当前系数。
R(U)=3U+1，U=5 时为16。此式只描述该实现的多项式阶段，不是所有 exp 算法的通用下限。
原始 x 不在此阶段保留，输入内存保持不变，最后 reload。

初始化时先广播 c5 并复制到五个 p，再把共享常量寄存器更新为 c4；
其后每个系数加载一次并用于五组 FMA，最后更新为下一系数。
两组系数不能因错误的初始化顺序要求第17个架构寄存器。
寄存器复制、常量载入以及其他阶段的峰值活跃值均必须计入完整指令表。

范围缩减可先在未来 p 槽位保存 nf；转换、加偏置、移位后把其生命周期转成 scale。
每一步由 builder 画清 def/use，实际寄存器编号由编译器决定。
分母可以覆盖 p，完成后释放 r/scale 槽位，用于 reload 原始输入和最终除法。
不要求 GCC 固定使用 ymm15；要求检查是否确有向量 stack spill，不能按源码变量数宣布无 spill。
检查目标是全部lane走快速路径时的主循环；异常回退调用标量函数的保存现场应单独标注，
不与快速主循环的寄存器spill混淆。

## 资源分析与 pipeline 的含义

计算主体共有15条向量计算指令：XOR1、MUL1、ROUND1、FNMADD2、CVTT1、PADDD1、
PSLLD1、Horner FMA5、分母FMA1、DIV1。加上ROUND额外1个和DIV额外2个执行微操作，
为18个执行微操作；实际循环还包括检查、broadcast/load、复制、store、循环控制。

计算主体的理想 port 分配：p0=7.5、p1=7.5、p5=3 cycles/vector。
VDIVPS 还有独立除法器约束，参考吞吐10 cycles/vector，因此有上限
`P <= 8/10 = 0.8 outputs/core-cycle`；这是 divider-only ceiling，不是可达到的完整 kernel 性能。
不能将理论峰值32 FLOPs/core-cycle或不明口径的exp FLOP计数用于推导该上限。

单组输入/常量已就绪的简化关键路径：XOR1+MUL3+ROUND6+范围缩减FMA10+
Horner25+分母FMA5+DIV17=67 cycles。DIV17是模型采用的数值；来源测量报告<=17。
67/10向上取整为7，仅为延迟/吞吐的粗略在途并行度启发，不是u7必须或u5不足的证明。

必须纠正此前讨论中的简化：16个YMM是架构名字，不是CPU物理向量寄存器总量。
编译器按程序顺序的值存活分配寄存器；CPU重命名可使相邻迭代的同名寄存器对应不同物理版本。
store的源依赖在重命名后保留旧版本，不能由“旧DIV还没算完”推导出下一tile必须等结果写出才复用名字。
跨迭代重叠还受ROB、scheduler、物理寄存器等约束，不能假设无限重命名能力。

交付两类图：(1)准确def/use DAG和阶段活跃值表；(2)标明假设的示意pipeline。
没有汇编和实测/模型依据，不将手画每cycle表称为CPU实际执行序列。
有llvm-mca时可按Broadwell对选定主循环静态分析，注明编译器模型不等于本机测量。

## 验证与基准交付

独立目录建议 `csrc/tests/exp_silu_avx2/`，build产物在忽略的 `build/exp_silu_avx2/`。
保留exp与SiLU分别可运行的baseline、u1/u2/u4/u5入口；baseline不允许自动向量化，编译flags记录。
同一数学近似比较展开，另用系统expf标量baseline衡量整体改进，禁止混淆两种比较。

正确性：稠密区间采样、固定种子随机、零和有符号零、所有范围缩减半整数边界的邻近float、
快速范围两端及nextafter邻点、大幅有限值、Inf/NaN、混合快速/回退向量。
长度0..81覆盖8和40边界，再测大数组；4-byte偏移地址，前后哨兵，输入不可变，两次不同旧输出。
报告最坏exp相对误差及位置、SiLU最大绝对/归一化误差及位置；必须全元素判定而不是只报均值。
目标机器运行ASan/UBSan及普通优化构建。异常输入不用于主性能数据，单独说明回退成本。

基准先正确性再计时；单核绑核、尽量保持SMT sibling空闲，预热、重复、校验和防止消除。
输入输出分离，重复调用使用原始输入，不能把上一次SiLU输出作为下一次输入。
覆盖L1内小数组以及1024、16384、262144、4194304元素；分别说明工作集与热/大数组条件。
同时提供exp-only和SiLU-only结果；优先ns/element、elements/s，perf权限允许时报告真实core cycles。
perf不可用时明确降级为wall time，不将TSC ticks当core cycles，不按2.4GHz推算测得周期。
报告CPU/compiler/flags/affinity/SMT/FTZ-DAZ、repetitions和统计方法。

## 机器资料与待确认事项

已记录的架构参考值见 `artifacts/machine.md`，不是ECE006所有指令的本机测量。
- FMA latency5，RT0.5，p01；MUL latency3，RT0.5，p01。
- ROUND latency6，2*p1，RT2；CVTT latency3，p1；整数ADD latency1，p15；立即数移位latency1，p0。
- DIV参考latency<=17，3执行微操作2*p0+1*p015，unrolled RT10。
- 256-bit load：LLVM模型latency6；来源测量memory->result<=6；broadcast延迟不同来源口径不同。

用户在ECE006协助确认：实际GCC版本、AVX2/FMA flags、可绑CPU及SMT sibling、perf权限及实际能否计数、
可用llvm-mca/objdump。FTZ/DAZ由后续C驱动读取MXCSR，不要求用户在shell猜测。
AVX持续频率、真实吞吐、cache/NUMA影响通过基准确认；不是选择设计前必须问齐的条件。
不需要用户重新查已确认的16个YMM或32KiB L1；除非实际lscpu与记录不符。

用户可在ECE006运行以下只读环境检查并发回输出；perf失败本身也应保留：

```bash
hostname
lscpu | sed -n '1,32p'
gcc --version | head -n 1
taskset -pc $$
lscpu -e=CPU,NODE,SOCKET,CORE,ONLINE
cat /proc/sys/kernel/perf_event_paranoid
command -v perf
command -v objdump
command -v llvm-mca
perf stat -e cycles:u,instructions:u -- sleep 0.1
```

最后一条只检查计数权限，不测任何kernel，也不能用它推导CPU实际频率。

来源：
- https://uops.info/html-instr/VDIVPS_YMM_YMM_YMM.html#BDW
- https://uops.info/html-instr/VFMADD213PS_YMM_YMM_YMM.html#BDW
- https://uops.info/table.html
- https://raw.githubusercontent.com/llvm/llvm-project/main/llvm/lib/Target/X86/X86SchedBroadwell.td
- https://raw.githubusercontent.com/ARM-software/optimized-routines/master/math/aarch64/advsimd/expf.c
  （只参考范围缩减常量和原理，不移植NEON代码或照搬其系数/误差承诺。）

## 完成条件

设计与后续实现计划经确认；独立实现与测试、可复现runner和汇编导出完成；
有目标执行证据才声称正确性/性能通过。若只能本地验证，明确交付范围与待用户运行的精确命令。
u5只是候选；不以达到0.8或比标量快的预期代替实测结论。

## 设计检查记录

独立builder检查于2026-10-28完成：没有阻止制定实现计划的重要未决问题。
根据检查补充了浮点环境要求，以及快速循环spill与回退路径保存现场的区分。
用户于后续对话以“继续”确认设计，并指定直接在dev-from-main分支实现。
