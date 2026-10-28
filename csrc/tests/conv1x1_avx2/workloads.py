"""Extract the actual 16 C2f Conv1x1 calls, with their layer identities."""
import csv
from pathlib import Path
import sys


def main():
    if len(sys.argv) != 3:
        raise SystemExit('Usage: workloads.py source.csv output.tsv')
    layers = {2, 4, 6, 8, 12, 15, 18, 21}
    selected = []
    with open(sys.argv[1], newline='') as stream:
        for row in csv.DictReader(stream):
            if int(row['top_module']) not in layers or row['operation'] not in ('cv1', 'cv2'):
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
    if len(selected) != 16 or len({name for name, _ in selected}) != 16:
        raise ValueError('Expected 16 distinct C2f Conv1x1 call identities')
    Path(sys.argv[2]).write_text(''.join(name + '\t' + '\t'.join(map(str, shape)) + '\n'
                                       for name, shape in selected))
    print('Prepared 16 C2f Conv1x1 calls (synthetic values at real model dimensions).')


if __name__ == '__main__':
    main()
