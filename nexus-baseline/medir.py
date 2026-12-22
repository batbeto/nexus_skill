"""Soma tokens, chamadas e agentes a partir de um resultado de `claude plugin eval --keep-temp`.
Uso: python medir.py <pasta-do-resultado>   (grava medidas.json nela)"""
import json, os, sys
pasta = sys.argv[1]
res = json.load(open(os.path.join(pasta, "aggregate-result.json"), encoding="utf-8"))
campos = ("input_tokens", "cache_creation_input_tokens", "cache_read_input_tokens", "output_tokens")

def ler(caminho):
    if not caminho or not os.path.exists(caminho):
        return None
    final, inicial, chamadas, agentes = None, None, set(), set()
    for linha in open(caminho, encoding="utf-8"):
        try: m = json.loads(linha)
        except ValueError: continue
        msg = m.get("message") or {}
        if m.get("type") == "assistant":
            chamadas.add(msg.get("id"))
            u = msg.get("usage")
            if u and inicial is None and not m.get("parent_tool_use_id"):
                inicial = sum(u.get(c, 0) for c in campos[:3])
            for b in msg.get("content") or []:
                if isinstance(b, dict) and b.get("type") == "tool_use" and b.get("name") in ("Agent", "Task"):
                    agentes.add(b.get("id"))
        if m.get("type") == "result":
            final = m
    if final is None:
        return None
    mu = final.get("modelUsage") or {}
    if mu:
        nomes = ("inputTokens", "cacheCreationInputTokens", "cacheReadInputTokens", "outputTokens")
        tok = {c: sum(v.get(n, 0) for v in mu.values()) for c, n in zip(campos, nomes)}
    else:
        tok = {c: (final.get("usage") or {}).get(c, 0) for c in campos}
    return {"contexto_inicial": inicial, **tok, "chamadas": len(chamadas), "agentes": len(agentes)}

linhas = []
for caso in res["cases"]:
    for braco, runs in caso["arms"].items():
        for i, r in enumerate(runs or []):
            linhas.append({"caso": caso["name"], "braco": braco, "execucao": i + 1, "nota": r.get("score"),
                           "custo_usd": r.get("costUsd"), "segundos": r.get("durationSeconds"),
                           "erro": r.get("error"), "uso": ler(r.get("tracePath"))})
json.dump(linhas, open(os.path.join(pasta, "medidas.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)

print(f"{'caso':22}{'braco':9}{'nota':>6}{'contexto':>10}{'entrada+saida':>15}{'chamadas':>9}{'agentes':>8}{'USD':>8}{'seg':>6}")
grupos = {}
for l in linhas: grupos.setdefault((l["caso"], l["braco"]), []).append(l)
for (caso, braco), g in grupos.items():
    media = lambda v: sum(v) / len(v) if v else None
    fmt = lambda v, f: format(v, f) if v is not None else "N/D"
    usos = [l["uso"] for l in g if l["uso"] and not l["erro"]]
    print(f"{caso:22}{braco:9}{fmt(media([l['nota'] for l in g]), '.2f'):>6}"
          f"{fmt(media([u['contexto_inicial'] for u in usos if u['contexto_inicial']]), '.0f'):>10}"
          f"{fmt(media([sum(u[c] for c in campos) for u in usos]), '.0f'):>15}"
          f"{fmt(media([u['chamadas'] for u in usos]), '.1f'):>9}{fmt(media([u['agentes'] for u in usos]), '.1f'):>8}"
          f"{fmt(media([l['custo_usd'] for l in g]), '.3f'):>8}{fmt(media([l['segundos'] for l in g]), '.0f'):>6}")
erros = sum(1 for l in linhas if l["erro"])
if erros: print(f"ATENCAO: {erros} execucao(oes) com erro; nao use estas medidas como base.")
