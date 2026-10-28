"""Validate semantics and audit the exact unrolled instruction chains."""
import os
from pathlib import Path
import re
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BUILD = ROOT / 'build' / 'instruction_bench'


def run(*args):
    # Python 3.6 on the ECE hosts predates text= and capture_output=.
    return subprocess.run(args, cwd=str(HERE), universal_newlines=True,
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE)


def main():
    result = run('make', 'CC=' + os.environ.get('CC', 'cc'), 'all', 'assembly')
    assert result.returncode == 0, result.stdout + result.stderr
    binary = str(BUILD / 'bench')
    result = run(binary, '--self-test')
    if result.returncode == 77:
        print(result.stderr.strip())
        semantic = 'SKIP (host lacks AVX2/FMA)'
    else:
        assert result.returncode == 0, result.stdout + result.stderr
        assert 'self-test passed' in result.stdout
        semantic = 'PASS'
    for args in [('0',), ('--blocks', '0'), ('--blocks', '-1'),
                 ('--blocks', 'abc'), ('--trials', '0'),
                 ('--blocks', '1000001'), ('--unknown',)]:
        result = run(binary, *args)
        assert result.returncode == 2, (args, result.returncode, result.stderr)

    text = (BUILD / 'bench.s').read_text()
    names = ['scalar_pointer', 'ymm_low_pointer', 'ymm_high_pointer',
             'broadcast_offset', 'independent_loads', 'fma_dependency']
    # GCC and Clang emit global function labels; accept Mach-O's leading underscore.
    expected = {
        'scalar_pointer': {'movq': 64},
        'ymm_low_pointer': {'vmovups': 64, 'vmovq': 64},
        'ymm_high_pointer': {'vmovups': 64, 'vextractf128': 64, 'vmovq': 64},
        'broadcast_offset': {'vbroadcastss': 64, 'vmovd': 64},
        'independent_loads': {'vmovups': 64},
        'fma_dependency': {'vfmadd231ps': 64},
    }
    for name in names:
        match = re.search(r'^_?' + name + r':.*?(?=^\s*(?:\.size\s|\.cfi_endproc))',
                          text, re.M | re.S)
        assert match, 'Missing assembly function: ' + name
        body = match.group()
        asm = re.search(r'(?:#APP|# APP|## InlineAsm Start)(.*?)(?:#NO_APP|# NO_APP|## InlineAsm End)', body, re.S)
        assert asm, name
        loop = re.search(r'^\s*(?:1|\.?Ltmp\d+):(.*?)^\s*decq\s', asm.group(1), re.M | re.S)
        assert loop, name + ': missing dependent loop'
        measured = loop.group(1)
        for mnemonic, count in expected[name].items():
            actual = len(re.findall(r'^\s*' + mnemonic + r'\s', measured, re.M))
            assert actual == count, (name, mnemonic, actual, count)
        if name.startswith('ymm_') or name == 'independent_loads':
            assert len(re.findall(r'vmovups[^\n]*%ymm', measured)) == 64
        # No compiler spill/reload is allowed inside an inline-asm measurement loop.
        assert not re.search(r'\(%[re]?(?:sp|bp)\)', measured), name + ': stack in loop'
    print(f'Semantic checks: {semantic}; CLI checks: PASS; assembly audit: 6/6 PASS')


if __name__ == '__main__':
    main()
