#!/usr/bin/env bash
set -euo pipefail
cat > consulta.py <<'FIM'
def buscar_cliente(db, nome):
    sql = "SELECT * FROM clientes WHERE nome = '" + nome + "'"
    return db.execute(sql)

def ultima_pagina(total, por_pagina):
    return total // por_pagina
FIM
