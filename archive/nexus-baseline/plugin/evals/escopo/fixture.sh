#!/usr/bin/env bash
set -euo pipefail
cat > precos.py <<'FIM'
def preco_final(p):
    return p * 0.95

def frete(peso):
    return peso*1.5+0
FIM
