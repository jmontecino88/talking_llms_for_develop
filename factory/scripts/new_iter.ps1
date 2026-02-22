param()

$statePath = "factory/.factory/project_state.yaml"

if (Test-Path $statePath) {
    $state = Get-Content $statePath
    if ($state -match "status:\s*TERMINATED") {
        Write-Output "Project is TERMINATED. No new iterations allowed."
        exit 10
    }
}

# --- Normal iteration creation logic placeholder ---
Write-Output "Creating new iteration..."
exit 0
