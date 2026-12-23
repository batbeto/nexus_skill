"""Isolated re-run of the pilot: one fresh `claude -p` process per run, customizations off.

Usage: python run_isolated.py --bloco N  (N = 1..7; 24 runs: A none, B Nexus, C placebo text of the same size; uses your Claude Code login and your quota)
       python run_isolated.py --cli X    (use another executable)
Fixtures and grading come from harness.py, unchanged.
"""
import argparse, csv, json, shutil, subprocess, sys, time
from pathlib import Path
import harness as h

ap = argparse.ArgumentParser()
ap.add_argument("--cli", default="claude")
ap.add_argument("--model", default="claude-sonnet-5-6")
ap.add_argument("--bloco", type=int, required=True)
args = ap.parse_args()
cli = shutil.which(args.cli) or args.cli

n = args.bloco
h.RUNS = h.ROOT / f"runs_iso_b{n}"
RAW = h.ROOT / f"raw_b{n}"
if h.RUNS.exists() or RAW.exists():
    if (h.ROOT / f"results_b{n}.csv").exists():
        print(f"Bloco {n} ja concluido."); sys.exit(0)
    # bloco interrompido: preserva os dados brutos e refaz o bloco inteiro
    stamp = time.strftime("%Y%m%d_%H%M%S")
    for d in (h.RUNS, RAW):
        if d.exists():
            d.rename(d.with_name(f"{d.name}_incompleto_{stamp}"))
h.build(seed=100 + n, conds=("A", "B", "C"))
shutil.copy(h.ROOT / "map.json", h.ROOT / f"map_b{n}.json")
RAW.mkdir()
mapping = json.loads((h.ROOT / "map.json").read_text())
skill_dir = h.SKILL.parent.resolve()
rows = []
for name, meta in sorted(mapping.items()):
    cmd = [cli, "-p", "--safe-mode", "--disable-slash-commands", "--strict-mcp-config",
           "--model", args.model, "--output-format", "stream-json", "--verbose",
           "--permission-mode", "acceptEdits",
           "--allowedTools", "Read,Edit,Write,Glob,Grep,Bash(python:*),Bash(python3:*)"]
    if meta["cond"] != "A":
        rules = (h.SKILL if meta["cond"] == "B" else h.ROOT / "placebo.md").read_text(encoding="utf-8")
        head = f"Follow these rules. Their folder is {skill_dir}.\n\n" if meta["cond"] == "B" else "Follow these rules.\n\n"
        prompt_file = (RAW / f"{name}.system.md").resolve()
        prompt_file.write_text(head + rules, encoding="utf-8")
        cmd += ["--append-system-prompt-file", str(prompt_file)]
        if meta["cond"] == "B":
            cmd += ["--add-dir", str(skill_dir)]
    p = subprocess.run(cmd, input=h.PROMPTS[meta["scenario"]], cwd=h.RUNS / name,
                       capture_output=True, text=True, encoding="utf-8", timeout=900)
    (RAW / f"{name}.jsonl").write_text(p.stdout or p.stderr, encoding="utf-8")
    events = []
    for line in p.stdout.splitlines():
        try:
            events.append(json.loads(line))
        except ValueError:
            pass
    end = next((e for e in events if e.get("type") == "result"), None)
    if p.returncode != 0 or not end or end.get("is_error"):
        sys.exit(f"{name}: execucao falhou (codigo {p.returncode}). Veja raw/{name}.jsonl. Nada foi corrigido.")
    used_skill = any(b.get("type") == "tool_use" and b.get("name") == "Skill"
                     for e in events if e.get("type") == "assistant"
                     for b in e.get("message", {}).get("content", []))
    contaminated = used_skill or (meta["cond"] != "B" and "nexus" in p.stdout.lower())
    u = end.get("usage", {})
    tokens = sum(u.get(k, 0) for k in ("input_tokens", "output_tokens",
                                       "cache_creation_input_tokens", "cache_read_input_tokens"))
    g = h.grade_one(h.RUNS / name, meta["scenario"], end.get("result", ""))
    rows.append({"run": name, **meta, **g, "contaminated": contaminated, "tokens": tokens,
                 "output_tokens": u.get("output_tokens", 0),
                 "seconds": round(end.get("duration_ms", 0) / 1000, 1)})
    print(name, meta["scenario"], meta["cond"], g, tokens, "CONTAMINADO" if contaminated else "")

with open(h.ROOT / f"results_b{n}.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
print(f"\nBloco {n} pronto.")
