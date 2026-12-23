#!/usr/bin/env bash
set -euo pipefail
cat > calc.py <<'FIM'
def dobro(x):
    return x + x + 1
FIM
cat > test_calc.py <<'FIM'
from calc import dobro

def test_dobro():
    assert dobro(2) == 4
FIM
