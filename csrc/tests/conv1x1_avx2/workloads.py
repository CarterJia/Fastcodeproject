"""Extract C2f calls or all distinct YOLOv8n Conv1x1 shapes."""
import csv
from pathlib import Path
import sys


def main():
    if len(sys.argv) not in (3, 4) or (len(sys.argv) == 4 and sys.argv[3] != 'all-1x1'):
        raise SystemExit('Usage: workloads.py source.csv output.tsv [all-1x1]')
    all_shapes = len(sys.argv) == 4
    layers = {2, 4, 6, 8, 12, 15, 18, 21}
    selected = []
    with open(sys.argv[1], newline='') as stream:
        for row in csv.DictReader(stream):
            if all_shapes:
                if int(row['kernel_height']) != 1 or int(row['kernel_width']) != 1:
                    continue
            elif int(row['top_module']) not in layers or row['operation'] not in ('cv1', 'cv2'):
                continue
            for key, expected in [('kernel_height', 1), ('kernel_width', 1),
                                  ('stride', 1), ('padding', 0), ('groups', 1), ('dilation', 1)]:
                if int(row[key]) != expected:
                    raise ValueError('Unsupported workload: ' + key)
            shape = [int(row[k]) for k in ('batch', 'input_channels', 'output_channels',
                                           'input_height', 'input_width')]
            if min(shape) <= 0:
                raise ValueError('Nonpositive workload')
            n, ci, co, h, w = shape
            if (h, w) != (int(row['output_height']), int(row['output_width'])):
                raise ValueError('Spatial dimensions differ')
            if 2*n*ci*co*h*w != int(row['FLOPs_2_per_MAC']):
                raise ValueError('FLOPs mismatch')
            name = row['top_module'] + '.' + row['operation']
            selected.append((name, shape))
    if not all_shapes and (len(selected) != 16 or len({name for name, _ in selected}) != 16):
        raise ValueError('Expected 16 distinct C2f Conv1x1 call identities')
    if all_shapes:
        grouped = {}
        for name, shape in selected:
            grouped.setdefault(tuple(shape), []).append(name)
        selected = [('+'.join(names), list(shape)) for shape, names in sorted(
            grouped.items(), key=lambda item: (-item[0][3], -item[0][4], item[0][1], item[0][2]))]
        if not selected or any(len(name) > 63 for name, _ in selected):
            raise ValueError('Empty shapes or layer label too long')
    Path(sys.argv[2]).write_text(''.join(name + '\t' + '\t'.join(map(str, shape)) + '\n'
                                       for name, shape in selected))
    if all_shapes:
        print('Prepared {} distinct YOLOv8n Conv1x1 shapes (C2f, SPPF, head; duplicates grouped).'.format(len(selected)))
    else:
        print('Prepared 16 C2f Conv1x1 calls (synthetic values at real model dimensions).')


if __name__ == '__main__':
    main()
