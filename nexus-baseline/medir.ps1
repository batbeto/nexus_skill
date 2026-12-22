# Resume tokens, chamadas e agentes de um resultado de "claude plugin eval --keep-temp".
# Uso: powershell -ExecutionPolicy Bypass -File .\medir.ps1 resultados\antes
param([Parameter(Mandatory = $true)][string]$Pasta)
$ErrorActionPreference = 'Stop'
$res = Get-Content -Raw -Encoding UTF8 (Join-Path $Pasta 'aggregate-result.json') | ConvertFrom-Json

function Ler-Trace($caminho) {
  if (-not $caminho -or -not (Test-Path -LiteralPath $caminho)) { return $null }
  $final = $null; $inicial = $null; $chamadas = @{}; $agentes = @{}
  foreach ($linha in Get-Content -LiteralPath $caminho -Encoding UTF8) {
    try { $m = $linha | ConvertFrom-Json } catch { continue }
    if ($m.type -eq 'assistant') {
      if ($m.message.id) { $chamadas[$m.message.id] = 1 }
      $u = $m.message.usage
      if ($u -and $null -eq $inicial -and -not $m.parent_tool_use_id) {
        $inicial = [long]$u.input_tokens + [long]$u.cache_creation_input_tokens + [long]$u.cache_read_input_tokens
      }
      foreach ($b in @($m.message.content)) {
        if ($b.type -eq 'tool_use' -and ($b.name -eq 'Agent' -or $b.name -eq 'Task')) { $agentes[$b.id] = 1 }
      }
    }
    if ($m.type -eq 'result') { $final = $m }
  }
  if ($null -eq $final) { return $null }
  $total = [long]0
  $modelos = @()
  if ($final.modelUsage) { $modelos = @($final.modelUsage.PSObject.Properties | ForEach-Object { $_.Value }) }
  if ($modelos.Count -gt 0) {
    foreach ($v in $modelos) { $total += [long]$v.inputTokens + [long]$v.cacheCreationInputTokens + [long]$v.cacheReadInputTokens + [long]$v.outputTokens }
  } else {
    $u = $final.usage
    $total = [long]$u.input_tokens + [long]$u.cache_creation_input_tokens + [long]$u.cache_read_input_tokens + [long]$u.output_tokens
  }
  [pscustomobject]@{ contexto_inicial = $inicial; tokens_total = $total; chamadas = $chamadas.Count; agentes = $agentes.Count }
}

$linhas = foreach ($caso in $res.cases) {
  foreach ($braco in $caso.arms.PSObject.Properties) {
    $i = 0
    foreach ($r in @($braco.Value)) {
      if ($null -eq $r) { continue }
      $i++
      $u = Ler-Trace $r.tracePath
      [pscustomobject]@{
        caso = $caso.name; braco = $braco.Name; execucao = $i; nota = $r.score
        custo_usd = $r.costUsd; segundos = $r.durationSeconds; erro = $r.error
        contexto_inicial = $u.contexto_inicial; tokens_total = $u.tokens_total
        chamadas = $u.chamadas; agentes = $u.agentes
      }
    }
  }
}
ConvertTo-Json -InputObject @($linhas) -Depth 4 | Set-Content -Encoding UTF8 (Join-Path $Pasta 'medidas.json')

$linhas | Group-Object caso, braco | ForEach-Object {
  $g = $_.Group
  $ok = @($g | Where-Object { -not $_.erro })
  [pscustomobject]@{
    caso = $g[0].caso; braco = $g[0].braco
    nota = [math]::Round(($g | Measure-Object nota -Average).Average, 2)
    contexto = [math]::Round(($ok | Measure-Object contexto_inicial -Average).Average)
    tokens = [math]::Round(($ok | Measure-Object tokens_total -Average).Average)
    agentes = [math]::Round(($ok | Measure-Object agentes -Average).Average, 1)
    usd = [math]::Round(($g | Measure-Object custo_usd -Average).Average, 3)
    erros = $g.Count - $ok.Count
  }
} | Format-Table -AutoSize
$comErro = @($linhas | Where-Object { $_.erro })
if ($comErro.Count) { Write-Host "ATENCAO: $($comErro.Count) execucao(oes) com erro. Primeiro erro: $($comErro[0].erro)" }
