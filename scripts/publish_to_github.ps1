param(
    [string]$RepositoryUrl = "https://github.com/HLS-technologies/snowflake-data-pipeline.git",
    [string]$Branch = "main"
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

git rev-parse --show-toplevel *> $null
if ($LASTEXITCODE -ne 0) {
    throw "Run this script from inside a local clone of the existing repository. Clone it first with: git clone $RepositoryUrl"
}

$currentBranch = (git branch --show-current).Trim()
if ($currentBranch -ne $Branch) {
    throw "Switch to branch '$Branch' before publishing. Current branch: '$currentBranch'"
}

$remoteUrl = git remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0) {
    git remote add origin $RepositoryUrl
    if ($LASTEXITCODE -ne 0) { throw "Could not add the origin remote." }
    $remoteUrl = $RepositoryUrl
}

if ($remoteUrl.TrimEnd('/') -ne $RepositoryUrl.TrimEnd('/')) {
    throw "The origin remote does not match the expected repository. Current origin: $remoteUrl"
}

git add --all
if ($LASTEXITCODE -ne 0) { throw "git add failed." }

git diff --cached --quiet
if ($LASTEXITCODE -eq 1) {
    git commit -m "Update Snowflake data pipeline"
    if ($LASTEXITCODE -ne 0) { throw "Commit failed. Configure git user.name and git user.email, then retry." }
} elseif ($LASTEXITCODE -ne 0) {
    throw "Could not inspect staged changes."
}

git push --set-upstream origin $Branch
if ($LASTEXITCODE -ne 0) {
    throw "Push failed. Confirm that your GitHub account has write access and that your local branch is up to date."
}
