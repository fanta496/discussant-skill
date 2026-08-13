$ErrorActionPreference = "Stop"

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$skillDirectory = Join-Path $repositoryRoot "discussant"
$validator = Join-Path $env:USERPROFILE ".codex\skills\.system\skill-creator\scripts\quick_validate.py"

if (-not (Test-Path -LiteralPath $validator)) {
    throw "Codex skill validator not found: $validator"
}

$env:PYTHONUTF8 = "1"
python $validator $skillDirectory

$skillContent = Get-Content -LiteralPath (Join-Path $skillDirectory "SKILL.md") -Raw -Encoding utf8
if ($skillContent -match "\[TODO") {
    throw "SKILL.md still contains a TODO placeholder."
}

$requiredFiles = @(
    "README.md",
    "LICENSE",
    "discussant\agents\openai.yaml",
    "discussant\references\contract-template.md",
    "tests\acceptance-checklist.md",
    "tests\adversarial-prompts.md"
)

foreach ($relativePath in $requiredFiles) {
    $path = Join-Path $repositoryRoot $relativePath
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Missing required repository file: $relativePath"
    }
}

Write-Output "Repository validation passed."
