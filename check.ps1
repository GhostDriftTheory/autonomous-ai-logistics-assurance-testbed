$ErrorActionPreference = "Stop"
$env:ELAN_NO_UPDATE_CHECK = "1"

Write-Host "Checking Lean file..."
lake env lean .\AutonomousAILogisticsAssuranceTestbed.lean

Write-Host "Building Lake package..."
lake build

Write-Host "OK"
