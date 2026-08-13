$ErrorActionPreference = "Stop"

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$skillDirectory = Join-Path $repositoryRoot "discussant"
$validator = Join-Path $repositoryRoot "tools\quick_validate.py"

if (-not (Test-Path -LiteralPath $validator)) {
    throw "Repository validator not found: $validator"
}

$env:PYTHONUTF8 = "1"
python $validator $skillDirectory
if ($LASTEXITCODE -ne 0) {
    throw "Skill validation failed with exit code $LASTEXITCODE."
}

$skillContent = Get-Content -LiteralPath (Join-Path $skillDirectory "SKILL.md") -Raw -Encoding utf8
if ($skillContent -match "\[TODO") {
    throw "SKILL.md still contains a TODO placeholder."
}

$requiredFiles = @(
    "README.md",
    "LICENSE",
    "LICENSE-APACHE-2.0",
    "THIRD_PARTY_LICENSES.md",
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

$metadata = Get-Content -LiteralPath (Join-Path $skillDirectory "agents\openai.yaml") -Raw -Encoding utf8
if ($metadata -notmatch "allow_implicit_invocation: false") {
    throw "openai.yaml must require explicit invocation."
}

Write-Output "Repository validation passed."
