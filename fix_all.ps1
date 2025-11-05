# Final comprehensive update
$ErrorActionPreference = "Continue"

Write-Host "Fixing all remaining references..." -ForegroundColor Cyan

# Fix package declarations
Write-Host "[1/3] Package declarations..." -ForegroundColor Green
$count = 0
Get-ChildItem -Path "lawnchair\src\com\vishwakarma\vlauncher" -Recurse -Include *.kt,*.java -ErrorAction SilentlyContinue | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    if ($content -match 'package app\.lawnchair') {
        $content = $content -replace 'package app\.lawnchair', 'package com.vishwakarma.vlauncher'
        Set-Content -Path $_.FullName -Value $content -NoNewline
        $count++
    }
}
Write-Host "Updated $count files" -ForegroundColor White

# Fix imports
Write-Host "[2/3] Imports..." -ForegroundColor Green
$importCount = 0
Get-ChildItem -Path "." -Recurse -Include *.kt,*.java -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notlike "*\build\*" } | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    if ($content -match 'import app\.lawnchair\.') {
        $content = $content -replace 'import app\.lawnchair\.', 'import com.vishwakarma.vlauncher.'
        Set-Content -Path $_.FullName -Value $content -NoNewline
        $importCount++
    }
}
Write-Host "Updated $importCount files" -ForegroundColor White

# Fix class references
Write-Host "[3/3] Class references..." -ForegroundColor Green
$classCount = 0
Get-ChildItem -Path "." -Recurse -Include *.kt,*.java -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notlike "*\build\*" } | ForEach-Object {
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
    if ($content -match '\blawnchairApp\b') {
        $content = $content -replace '\blawnchairApp\b', 'vishwakarmaApp'
        $changed = $true
    }
    
    if ($changed) {
        Set-Content -Path $_.FullName -Value $content -NoNewline
        $classCount++
    }
}
Write-Host "Updated $classCount files" -ForegroundColor White

Write-Host ""
Write-Host "COMPLETE! Updated:" -ForegroundColor Green
Write-Host "  Packages: $count" -ForegroundColor Gray
Write-Host "  Imports: $importCount" -ForegroundColor Gray
Write-Host "  Classes: $classCount" -ForegroundColor Gray
