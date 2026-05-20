Write-Host "=== NTK.Automation Test Suite ===" -ForegroundColor Cyan

Write-Host "`n[1] Importing NTK.Automation module..." -ForegroundColor Yellow
$modulePath = Join-Path $PSScriptRoot "..\NTK.Automation.psm1"
if (Test-Path $modulePath) {
    Import-Module $modulePath -Force
} else {
    Write-Host "Warning: Could not find NTK.Automation.psm1 at $modulePath. Attempting named import..." -ForegroundColor Yellow
    Import-Module NTK.Automation -Force
}
Write-Host "Module imported." -ForegroundColor Green

Write-Host "`n[2] Loading mock Graph environment..." -ForegroundColor Yellow
. "$PSScriptRoot\Mock-Graph.ps1"
Write-Host "Mock environment loaded." -ForegroundColor Green

Write-Host "`n[3] Functions available in NTK.Automation:" -ForegroundColor Yellow
$functions = Get-Command -Module NTK.Automation
$functions | Format-Table Name, Source -AutoSize

Write-Host "`n[4] Testing NTK.Users..." -ForegroundColor Yellow
try {
    $users = Get-NTKUser
    Write-Host "Users OK: $($users.Count) returned" -ForegroundColor Green
} catch {
    Write-Host "Users FAILED: $_" -ForegroundColor Red
}

Write-Host "`n[4.1] Testing New-NTKUser..." -ForegroundColor Yellow
try {
    $newUser = New-NTKUser -DisplayName "Test Bruker" -Alias "testbruker" -Department "IT" -Password "Password123!"
    if ($newUser.Method -eq "POST" -and $newUser.Uri -eq "/v1.0/users") {
        Write-Host "New-NTKUser OK: $($newUser.Uri)" -ForegroundColor Green
    }
    else {
        Write-Host "New-NTKUser FAILED: unexpected response" -ForegroundColor Red
    }
}
catch {
    Write-Host "New-NTKUser FAILED: $_" -ForegroundColor Red
}

Write-Host "`n[5] Testing NTK.Groups..." -ForegroundColor Yellow
try {
    $groups = Get-NTKGroup
    Write-Host "Groups OK: $($groups.Count) returned" -ForegroundColor Green
} catch {
    Write-Host "Groups FAILED: $_" -ForegroundColor Red
}

Write-Host "`n[6] Testing NTK.Licensing..." -ForegroundColor Yellow
try {
    $licenses = Get-NTKLicenseSku
    Write-Host "Licensing OK: $($licenses.Count) returned" -ForegroundColor Green
} catch {
    Write-Host "Licensing FAILED: $_" -ForegroundColor Red
}

Write-Host "`n[7] Testing NTK.Logging..." -ForegroundColor Yellow
try {
    Write-NTKLog -Message "Test log entry from NTK.Automation.Tests" -Level Info
    Write-Host "Logging OK" -ForegroundColor Green
} catch {
    Write-Host "Logging FAILED: $_" -ForegroundColor Red
}

Write-Host "`n[8] Testing NTK.Reporting..." -ForegroundColor Yellow
try {
    $ur = Get-NTKUserReport
    $gr = Get-NTKGroupReport
    $lr = Get-NTKLicenseReport -SkuId "M365_BUSINESS_PREMIUM"

    Write-Host "Reporting OK (3 reports generated)" -ForegroundColor Green
} catch {
    Write-Host "Reporting FAILED: $_" -ForegroundColor Red
}

Write-Host "`n[9] Testing Get-NTKReport..." -ForegroundColor Yellow
try {
    $full = Get-NTKReport

    if ($full -and $full.Users -and $full.Groups -and $full.Licensing) {
        Write-Host "Full report OK: Users=$($full.Users.Count), Groups=$($full.Groups.Count), Licensing=$($full.Licensing.Count)" -ForegroundColor Green
    }
    else {
        Write-Host "Full report FAILED: Missing one or more report sections" -ForegroundColor Red
    }
}
catch {
    Write-Host "Full report FAILED: $_" -ForegroundColor Red
}


Write-Host "`n=== Test Suite Complete ===" -ForegroundColor Cyan
