param()

$statePath = "factory/.factory/project_state.yaml"
$planPath = "PROJECT_PLAN.md"

if (!(Test-Path $statePath)) {
    Write-Output "PROJECT ACTIVE"
    exit 1
}

$state = Get-Content $statePath

if ($state -match "status:\s*TERMINATED") {
    Write-Output "PROJECT TERMINATED"
    exit 0
}

if (!(Test-Path $planPath)) {
    Write-Output "PROJECT ACTIVE"
    exit 1
}

$unchecked = Select-String -Path $planPath -Pattern "- \[ \]"
if ($unchecked) {
    Write-Output "PROJECT ACTIVE"
    exit 1
}

$validateScript = "factory/scripts/validate.ps1"
if (Test-Path $validateScript) {
    & $validateScript
    if ($LASTEXITCODE -ne 0) {
        Write-Output "PROJECT ACTIVE"
        exit 1
    }
}

$gitStatus = git status --porcelain
if ($gitStatus) {
    Write-Output "PROJECT ACTIVE"
    exit 1
}

Write-Output "PROJECT ACTIVE"
exit 0
