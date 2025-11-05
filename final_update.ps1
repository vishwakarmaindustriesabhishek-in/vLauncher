# Final comprehensive update for all remaining references
$ErrorActionPreference = "Continue"

Write-Host "Final Update Pass - Fixing all remaining references" -ForegroundColor Cyan
Write-Host ""

# Update all package declarations
Write-Host "[1/4] Fixing package declarations..." -ForegroundColor Green
$count = 0
Get-ChildItem -Path "lawnchair\src\com\vishwakarma\vlauncher" -Recurse -Include *.kt,*.java -ErrorAction SilentlyContinue | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    if ($content -match 'package app\.lawnchair') {
        $content = $content -replace 'package app\.lawnchair', 'package com.vishwakarma.vlauncher'
        Set-Content -Path $_.FullName -Value $content -NoNewline
        $count++
        Write-Host "  Fixed: $($_.Name)" -ForegroundColor Gray
    }
}
Write-Host "  Updated $count files" -ForegroundColor White
Write-Host ""

# Update all imports in the entire codebase
Write-Host "[2/4] Fixing imports across entire codebase..." -ForegroundColor Green
$importCount = 0
Get-ChildItem -Path "." -Recurse -Include *.kt,*.java -ErrorAction SilentlyContinue | 
    Where-Object { $_.FullName -notlike "*\build\*" -and $_.FullName -notlike "*\.gradle\*" -and $_.FullName -notlike "*\.git\*" } | 
    ForEach-Object {
        $content = Get-Content $_.FullName -Raw
        if ($content -match 'import app\.lawnchair\.') {
            $content = $content -replace 'import app\.lawnchair\.', 'import com.vishwakarma.vlauncher.'
            Set-Content -Path $_.FullName -Value $content -NoNewline
            $importCount++
        }
    }
Write-Host "  Updated $importCount files" -ForegroundColor White
Write-Host ""

# Update class references
Write-Host "[3/4] Fixing class references..." -ForegroundColor Green
$classCount = 0
Get-ChildItem -Path "." -Recurse -Include *.kt,*.java -ErrorAction SilentlyContinue | 
    Where-Object { $_.FullName -notlike "*\build\*" -and $_.FullName -notlike "*\.gradle\*" } | 
    ForEach-Object {
        $content = Get-Content $_.FullName -Raw
        $changed = $false
        
        if ($content -match '\bLawnchairApp\b') {
            $content = $content -replace '\bLawnchairApp\b', 'VishwakarmaApp'
            $changed = $true
        }
        if ($content -match '\bLawnchairLauncher\b') {
            $content = $content -replace '\bLawnchairLauncher\b', 'VishwakarmaLauncher'
            $changed = $true
        }
        if ($content -match '\bLawnchairAccessibilityService\b') {
            $content = $content -replace '\bLawnchairAccessibilityService\b', 'VishwakarmaAccessibilityService'
            $changed = $true
        }
        if ($content -match '\blawnchairApp\b') {
            $content = $content -replace '\blawnchairApp\b', 'vishwakarmaApp'
            $changed = $true
        }
        
        if ($changed) {
            Set-Content -Path $_.FullName -Value $content -NoNewline
            $classCount++
        }
    }
Write-Host "  Updated $classCount files" -ForegroundColor White
Write-Host ""

# Verify critical files
Write-Host "[4/4] Verifying critical files..." -ForegroundColor Green
$issues = @()

# Check if VishwakarmaApp exists
if (Test-Path "lawnchair\src\com\vishwakarma\vlauncher\VishwakarmaApp.kt") {
    Write-Host "  ✓ VishwakarmaApp.kt exists" -ForegroundColor Green
} else {
    $issues += "VishwakarmaApp.kt not found"
}

# Check if VishwakarmaLauncher exists
if (Test-Path "lawnchair\src\com\vishwakarma\vlauncher\VishwakarmaLauncher.kt") {
    Write-Host "  ✓ VishwakarmaLauncher.kt exists" -ForegroundColor Green
} else {
    $issues += "VishwakarmaLauncher.kt not found"
}

# Check if old package is removed
$oldPath = "lawnchair\src\app"
if (-not (Test-Path $oldPath)) {
    Write-Host "  ✓ Old package removed" -ForegroundColor Green
} else {
    $issues += "Old app.lawnchair package still exists"
}

Write-Host ""

if ($issues.Count -eq 0) {
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "ALL UPDATES COMPLETE!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Summary:" -ForegroundColor White
    Write-Host "  Package declarations: $count" -ForegroundColor Gray
    Write-Host "  Imports updated: $importCount" -ForegroundColor Gray
    Write-Host "  Class references: $classCount" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Ready to build!" -ForegroundColor Cyan
    Write-Host "  .\gradlew assembleLawnWithQuickstepGithubDebug" -ForegroundColor White
} else {
    Write-Host "Issues found:" -ForegroundColor Yellow
    foreach ($issue in $issues) {
        Write-Host "  - $issue" -ForegroundColor Yellow
    }
}
Write-Host ""
