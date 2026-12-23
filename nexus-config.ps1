# Applies skills/nexus-config.json to the agent files of this repository.
# Changes only the model and effort lines. Copy the agents again afterwards.
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$cfg = Get-Content -Raw -LiteralPath (Join-Path $root 'skills/nexus-config.json') | ConvertFrom-Json
$utf8 = New-Object System.Text.UTF8Encoding($false)
$efforts = 'low', 'medium', 'high', 'xhigh', 'max', 'ultra'
$pending = @{}

function Set-Line([string]$text, [string]$pattern, [string]$line, [string]$file) {
    $re = [regex]"(?m)^$pattern[^\r\n]*"
    if (-not $re.IsMatch($text)) { throw "No '$pattern' line in $file" }
    return $re.Replace($text, $line.Replace('$', '$$'), 1)
}

# Validate and prepare every file first, so an error leaves nothing half changed.
foreach ($agent in $cfg.agents.PSObject.Properties) {
    $role = $agent.Value
    if ('fast', 'default', 'critical' -notcontains $role) { throw "Unknown role '$role' for $($agent.Name)" }
    foreach ($platform in 'claude', 'codex') {
        $m = $cfg.$platform.$role
        if ($m.model -notmatch '^[A-Za-z0-9._-]+$') { throw "Invalid model for $platform/$role" }
        if ($m.effort -and ($efforts -cnotcontains $m.effort)) { throw "Invalid effort for $platform/$role" }
    }

    $md = Join-Path $root "agents/$($agent.Name).md"
    $text = [IO.File]::ReadAllText($md)
    $c = $cfg.claude.$role
    $text = Set-Line $text 'model:' "model: $($c.model)" $md
    if ($c.effort -and $text -match '(?m)^effort:') { $text = Set-Line $text 'effort:' "effort: $($c.effort)" $md }
    $pending[$md] = $text

    $toml = Join-Path $root "skills/assets/codex/agents/$($agent.Name).toml"
    $text = [IO.File]::ReadAllText($toml)
    $x = $cfg.codex.$role
    $text = Set-Line $text 'model = ' "model = `"$($x.model)`"" $toml
    $text = Set-Line $text 'model_reasoning_effort = ' "model_reasoning_effort = `"$($x.effort)`"" $toml
    $pending[$toml] = $text
}

$example = Join-Path $root 'skills/assets/codex/config.example.toml'
$text = [IO.File]::ReadAllText($example)
$text = Set-Line $text 'default_subagent_model = ' "default_subagent_model = `"$($cfg.codex.default.model)`"" $example
$text = Set-Line $text 'default_subagent_reasoning_effort = ' "default_subagent_reasoning_effort = `"$($cfg.codex.default.effort)`"" $example
$pending[$example] = $text

$changed = 0
foreach ($file in $pending.Keys) {
    if ([IO.File]::ReadAllText($file) -cne $pending[$file]) {
        [IO.File]::WriteAllText($file, $pending[$file], $utf8)
        $changed++
    }
}
Write-Host "Files changed: $changed"
