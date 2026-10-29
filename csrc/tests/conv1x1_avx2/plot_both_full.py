"""Plot genuine both-full layer_summary.csv; matplotlib needed only for plotting."""
import argparse
import csv
from pathlib import Path


def read_results(path):
    groups = {}
    allowed = {'pytorch', 'both_full_included', 'both_prepacked_compute'}
    with path.open() as handle:
        for row in csv.DictReader(handle):
            if row['method'] not in allowed:
                raise ValueError('Requires BOTH-packed results; refuses input-only/other scopes')
            key = tuple(int(row[k]) for k in ('cin','cout','h','w'))
            case = (row['method'], int(row['mr']))
            group = groups.setdefault(key, {})
            if case in group:
                raise ValueError('Duplicate shape/method')
            value = float(row['flops_per_core_cycle'])
            if not 0 < value < float('inf'):
                raise ValueError('Invalid throughput')
            group[case] = value
    required = {('pytorch',0)} | {(scope,mr) for scope in allowed-{'pytorch'} for mr in (4,5,6,10)}
    if not groups or any(set(g) != required for g in groups.values()):
        raise ValueError('Every shape must contain PyTorch and four tiles in BOTH scopes')
    return groups


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('summary',type=Path)
    parser.add_argument('output',type=Path)
    args=parser.parse_args()
    groups=read_results(args.summary)
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    from matplotlib.lines import Line2D
    from matplotlib.patches import Patch
    plt.rcParams.update({'font.family':'DejaVu Sans','font.size':11,
                         'axes.spines.top':False,'axes.spines.right':False,
                         'svg.fonttype':'none','pdf.fonttype':42})
    sizes=sorted({(k[2],k[3]) for k in groups},reverse=True)
    if len(sizes)!=4:
        raise ValueError('Expected four H/W groups from the 19-shape suite')
    args.output.mkdir(parents=True,exist_ok=True)
    def save(fig,name):
        for ext in ('png','svg','pdf'):
            fig.savefig(args.output/(name+'.'+ext),dpi=180)
        plt.close(fig)
    def keys(hw): return sorted(k for k in groups if k[2:]==hw)
    def style(ax,hw,ks):
        ax.set_title('H × W = {} × {}'.format(*hw),loc='left',fontweight='bold')
        ax.set_ylim(0,34);ax.set_yticks([0,8,16,24,32]);ax.grid(axis='y',alpha=.15)
        ax.set_axisbelow(True);ax.axhline(32,color='#263F50',ls='--',lw=1.3)
        ax.set_xticks(range(len(ks)),[f'{k[0]}→{k[1]}' for k in ks])
        ax.set_ylabel('FP32 FLOPs / core cycle')
    fig,axes=plt.subplots(2,2,figsize=(14,9),sharey=True)
    lines=[('pytorch',0,'PyTorch','#8294A0','o'),
           ('both_full_included',4,'4×24 · BOTH packing included','#E77913','s'),
           ('both_prepacked_compute',4,'4×24 · BOTH packing excluded','#008B88','^')]
    for ax,hw in zip(axes.flat,sizes):
        ks=keys(hw);style(ax,hw,ks)
        for method,mr,label,color,marker in lines:
            ax.plot(range(len(ks)),[groups[k][(method,mr)] for k in ks],label=label,color=color,marker=marker,lw=2)
        ax.set_xlabel('Input channels → Output channels')
    handles=[Line2D([0],[0],color='#263F50',ls='--',label='Theoretical peak · 32')]
    handles += [Line2D([0],[0],color=c,marker=m,label=l) for _,_,l,c,m in lines]
    fig.suptitle('Complete Conv1×1 · BOTH input and weight packing · 4×24',fontsize=18,fontweight='bold')
    fig.legend(handles=handles,loc='upper center',bbox_to_anchor=(.5,.94),ncol=2,frameon=False)
    fig.subplots_adjust(top=.79,bottom=.14,hspace=.4,wspace=.2)
    fig.text(.08,.045,'All packing is completed BEFORE computation. Included: repack both operands every call. Excluded: prepare both once.',fontsize=10)
    save(fig,'both_full_4x24_lines')
    fig,axes=plt.subplots(2,4,figsize=(24,11),sharey=True)
    tiles=[(6,'6×16','#008F8A'),(5,'5×16','#4682B0'),(4,'4×24','#E77913'),(10,'10×8','#8869A4'),(0,'PyTorch','#8294A0')]
    for r,scope in enumerate(('both_full_included','both_prepacked_compute')):
        for ax,hw in zip(axes[r],sizes):
            ks=keys(hw);style(ax,hw,ks)
            for j,(mr,label,color) in enumerate(tiles):
                method='pytorch' if mr==0 else scope
                ax.bar([i+(j-2)*.16 for i in range(len(ks))],
                       [groups[k][(method,mr)] for k in ks],width=.15,color=color)
            ax.tick_params(axis='x',labelrotation=35)
            ax.set_xlabel('Input channels → Output channels')
            ax.set_title(('BOTH packing included' if r==0 else 'BOTH packing excluded')+'\nH × W = {} × {}'.format(*hw),loc='left',fontweight='bold')
    fig.suptitle('Conv1×1: four kernel tiles versus PyTorch',fontsize=23,fontweight='bold')
    fig.legend(handles=[Patch(facecolor=c,label=l) for _,l,c in tiles]+[Line2D([0],[0],color='#263F50',ls='--',label='Theoretical peak · 32')],
               loc='upper center',bbox_to_anchor=(.5,.94),ncol=6,frameon=False)
    fig.subplots_adjust(top=.82,bottom=.14,hspace=.65,wspace=.24)
    fig.text(.07,.045,'Complete Cout/HW traversal · FP32 · batch=1 · single thread · measured user core cycles. PyTorch always measures full F.conv2d.',fontsize=12)
    fig.text(.07,.02,'Top: pack all weights and all input, then compute. Bottom: both operands prepared once outside timing; compute only. C allocation excluded.',fontsize=12)
    save(fig,'both_full_all_tiles_bars')
    print('Saved two figures as PNG, SVG, PDF:',args.output)


if __name__=='__main__':
    main()
