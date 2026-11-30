"""Reproduce compact plots from the reported kernel summaries."""
import csv
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

HERE = Path(__file__).resolve().parent
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':8,
    'axes.labelsize':8,'xtick.labelsize':6.5,'ytick.labelsize':7,
    'legend.fontsize':7,'axes.spines.top':False,'axes.spines.right':False,
    'pdf.fonttype':42})

def draw(name, size):
    with (HERE/'data'/('conv1x1_'+name+'.csv')).open() as f:
        rows=list(csv.DictReader(f))
    fig, ax=plt.subplots(figsize=size)
    x=list(range(len(rows))) if name=='yolo' else [int(r['ci']) for r in rows]
    for mode,label,color,marker in [('packed','AVX2/FMA','#1e5d9f','o'),('scalar','Scalar C','#a35a20','s')]:
        y=[float(r[mode]) for r in rows]
        lo=[v-float(r[mode+'_min']) for v,r in zip(y,rows)]
        hi=[float(r[mode+'_max'])-v for v,r in zip(y,rows)]
        ax.errorbar(x,y,yerr=[lo,hi],fmt=marker+'-',color=color,markersize=3,
                    capsize=2,linewidth=1,label=label)
    ax.axhline(32,color='#666666',ls='--',lw=1,label='Theoretical peak (32)')
    ax.set_ylim(0,34); ax.set_yticks([0,8,16,24,32])
    ax.grid(axis='y',color='#dddddd',lw=.5);ax.set_axisbelow(True)
    ax.set_ylabel('FLOPs/core-cycle')
    if name=='yolo':
        ax.set_xticks(x)
        ax.set_xticklabels([r['ci']+'→'+r['co']+'\n'+r['h']+'×'+r['w'] for r in rows],rotation=55,ha='right',fontsize=6)
        ax.set_xlabel('Input → output channels; H × W (N = 1)')
        ax.set_xlim(-.5,len(rows)-.5)
        ax.legend(loc='lower center',bbox_to_anchor=(.5,.12),frameon=False,ncol=3,fontsize=6.5,handlelength=1.6,columnspacing=.8)
    else:
        ax.set_xticks([32,128,256,384,512]);ax.set_xlabel('Input channels')
        ax.legend(loc='lower center',bbox_to_anchor=(.5,.12),frameon=False,fontsize=6.5)
    fig.tight_layout(pad=.6)
    for ext in ['pdf','png']:
        fig.savefig(HERE/'figures'/('conv1x1_'+name+'.'+ext),dpi=300)
    plt.close(fig)

draw('yolo',(4.65,2.25))
draw('reduction',(2.4,2.25))
# Compact SiLU panel uses the same transcribed default-A samples.
with (HERE/'data'/'silu.csv').open() as f:
    rows=list(csv.DictReader(f))
fig,ax=plt.subplots(figsize=(3.6,2.05))
x=[int(r['count']) for r in rows]
for mode,label,color,marker in [('scalar','Scalar C','#a35a20','s'),('vector40','AVX2/FMA (default A)','#1e5d9f','o')]:
    y=[float(r[mode+'_flops_per_core_cycle']) for r in rows]
    lo=[v-float(r[mode+'_min']) for v,r in zip(y,rows)]
    hi=[float(r[mode+'_max'])-v for v,r in zip(y,rows)]
    ax.errorbar(x,y,yerr=[lo,hi],fmt=marker+'-',color=color,markersize=3,
                capsize=2,linewidth=1,label=label)
ax.axhline(14.4,color='#666666',ls='--',lw=1,label='Theoretical peak (14.4)')
ax.set_ylim(0,15.4);ax.set_yticks([0,3,6,9,12,15]);ax.set_xscale('log')
ax.set_xticks([25600,102400,409600,1638400]);ax.set_xticklabels(['25.6k','102.4k','409.6k','1.64M'])
ax.minorticks_off();ax.set_ylabel('Equivalent FLOPs/core-cycle')
ax.set_xlabel('FP32 elements (log scale)')
ax.grid(axis='y',color='#dddddd',lw=.5);ax.set_axisbelow(True)
ax.legend(loc='lower right',bbox_to_anchor=(1,.12),frameon=False,fontsize=7,labelspacing=.25)
fig.tight_layout(pad=.6)
for ext in ['pdf','png']:
    fig.savefig(HERE/'figures'/('silu_yolo.'+ext),dpi=300)
plt.close(fig)
