#!/usr/bin/env bash
# Falha quando um SKILL.md chega a 20.000 bytes (corte de reanexação após compactação).
cd "$(dirname "$0")/.."
falhou=0
for f in skills/*/SKILL.md; do
  t=$(wc -c < "$f")
  if [ "$t" -ge 20000 ]; then echo "FALHOU: $f tem $t bytes"; falhou=1; else echo "OK: $f tem $t bytes"; fi
done
exit $falhou
