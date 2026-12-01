param(
    [string]$RepositoryName = "snowflake-data-pipeline",
    [switch]$Public
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "Git is not installed. Install Git, then run this script again."
}
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) is not installed. Install it from https://cli.github.com/, then run this script again."
}

gh auth status
if ($LASTEXITCODE -ne 0) {
    throw "Authenticate first by running: gh auth login"
}

if (-not (Test-Path ".git")) {
    git init -b main
    if ($LASTEXITCODE -ne 0) { throw "git init failed." }
}

git add .
if ($LASTEXITCODE -ne 0) { throw "git add failed." }

$hasCommit = $true
git rev-parse --verify HEAD *> $null
if ($LASTEXITCODE -ne 0) { $hasCommit = $false }
if (-not $hasCommit) {
    git commit -m "Initial Snowflake data pipeline scaffold"
    if ($LASTEXITCODE -ne 0) { throw "Initial commit failed. Configure git user.name and git user.email, then retry." }
}

$ghArgs = @("repo", "create", $RepositoryName, "--source", ".", "--remote", "origin", "--push")
if ($Public) {
    $ghArgs += "--public"
} else {
    $ghArgs += "--private"
}

gh @ghArgs
if ($LASTEXITCODE -ne 0) {
    throw "GitHub repository creation/push failed. Check whether the repository already exists or whether your account has permission."
}
