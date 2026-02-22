param()

$statePath = "factory/.factory/project_state.yaml"
$statusScript = "factory/scripts/project_status.ps1"

& $statusScript

if ($LASTEXITCODE -ne 0) {
    Write-Output "Project cannot be terminated. Conditions not satisfied."
    exit 1
}

$commit = git rev-parse HEAD
$timestamp = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")

@"
status: TERMINATED
termination_commit: $commit
termination_ts_utc: $timestamp
"@ | Set-Content $statePath

Write-Output "PROJECT_STATUS: TERMINATED"
exit 0
