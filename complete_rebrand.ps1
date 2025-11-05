# Complete Vishwakarma Rebranding - Final Step
$ErrorActionPreference = "Continue"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "VISHWAKARMA COMPLETE REBRANDING" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Update package declarations in new location
Write-Host "[1/7] Updating package declarations..." -ForegroundColor Green
$count = 0
Get-ChildItem -Path "lawnchair\src\com\vishwakarma\vlauncher" -Recurse -Include *.kt,*.java | ForEach-Object {
    try {
        $content = Get-Content $_.FullName -Raw -ErrorAction Stop
        $original = $content
        $content = $content -replace 'package app\.lawnchair', 'package com.vishwakarma.vlauncher'
        $content = $content -replace 'Copyright \d+, Lawnchair', 'Copyright 2025, Vishwakarma Industries'
        $content = $content -replace 'Copyright \(c\) \d+, Lawnchair', 'Copyright (c) 2025, Vishwakarma Industries'
        if ($content -ne $original) {
            Set-Content -Path $_.FullName -Value $content -NoNewline
            $count++
        }
    } catch {}
}
Write-Host "  Updated: $count files" -ForegroundColor Gray
Write-Host ""

# Step 2: Rename Lawnchair*.kt files to Vishwakarma*.kt
Write-Host "[2/7] Renaming class files..." -ForegroundColor Green
$renamed = 0
Get-ChildItem -Path "lawnchair\src\com\vishwakarma\vlauncher" -Recurse -Filter "Lawnchair*.kt" | ForEach-Object {
    $newName = $_.Name -replace 'Lawnchair', 'Vishwakarma'
    try {
        Rename-Item -Path $_.FullName -NewName $newName -Force -ErrorAction Stop
        Write-Host "  $($_.Name) -> $newName" -ForegroundColor Gray
        $renamed++
    } catch {}
}
Write-Host "  Renamed: $renamed files" -ForegroundColor Gray
Write-Host ""

# Step 3: Update class names in new package
Write-Host "[3/7] Updating class names in new package..." -ForegroundColor Green
$classCount = 0
Get-ChildItem -Path "lawnchair\src\com\vishwakarma\vlauncher" -Recurse -Include *.kt,*.java | ForEach-Object {
    try {
        $content = Get-Content $_.FullName -Raw -ErrorAction Stop
        $original = $content
        
        # Update all Lawnchair class names
        $content = $content -replace '\bLawnchairApp\b', 'VishwakarmaApp'
        $content = $content -replace '\bLawnchairLauncher\b', 'VishwakarmaLauncher'
        $content = $content -replace '\bLawnchairAccessibilityService\b', 'VishwakarmaAccessibilityService'
        $content = $content -replace '\bLawnchairAppWidgetHostView\b', 'VishwakarmaAppWidgetHostView'
        $content = $content -replace '\bLawnchairLayoutFactory\b', 'VishwakarmaLayoutFactory'
        $content = $content -replace '\bLawnchairProcessInitializer\b', 'VishwakarmaProcessInitializer'
        $content = $content -replace '\bLawnchairWidgetHolder\b', 'VishwakarmaWidgetHolder'
        $content = $content -replace '\bLawnchairIconProvider\b', 'VishwakarmaIconProvider'
        $content = $content -replace '\bLawnchairBugReporter\b', 'VishwakarmaBugReporter'
        $content = $content -replace '\bLawnchairBackup\b', 'VishwakarmaBackup'
        $content = $content -replace '\bLawnchairAlphabeticalAppsList\b', 'VishwakarmaAlphabeticalAppsList'
        $content = $content -replace '\bLawnchairOverviewActionsView\b', 'VishwakarmaOverviewActionsView'
        $content = $content -replace '\bLawnchairRecentSuggestionProvider\b', 'VishwakarmaRecentSuggestionProvider'
        $content = $content -replace '\bLawnchairSearchAdapterProvider\b', 'VishwakarmaSearchAdapterProvider'
        $content = $content -replace '\bLawnchairSearchUiDelegate\b', 'VishwakarmaSearchUiDelegate'
        $content = $content -replace '\bLawnchairASISearchAlgorithm\b', 'VishwakarmaASISearchAlgorithm'
        $content = $content -replace '\bLawnchairAppSearchAlgorithm\b', 'VishwakarmaAppSearchAlgorithm'
        $content = $content -replace '\bLawnchairLocalSearchAlgorithm\b', 'VishwakarmaLocalSearchAlgorithm'
        $content = $content -replace '\bLawnchairSearchAlgorithm\b', 'VishwakarmaSearchAlgorithm'
        $content = $content -replace '\bLawnchairPopupDialog\b', 'VishwakarmaPopupDialog'
        $content = $content -replace '\bLawnchairShortcut\b', 'VishwakarmaShortcut'
        $content = $content -replace '\bLawnchairLink\b', 'VishwakarmaLink'
        $content = $content -replace '\bLawnchairLockedStateController\b', 'VishwakarmaLockedStateController'
        $content = $content -replace '\bLawnchairUtils\b', 'VishwakarmaUtils'
        $content = $content -replace '\bLawnchairWindowManagerProxy\b', 'VishwakarmaWindowManagerProxy'
        $content = $content -replace '\bLawnchairFloatingSurfaceView\b', 'VishwakarmaFloatingSurfaceView'
        $content = $content -replace '\bLawnchairScrimView\b', 'VishwakarmaScrimView'
        $content = $content -replace '\bLawnchairQuickstepCompat\b', 'VishwakarmaQuickstepCompat'
        $content = $content -replace '\blawnchairApp\b', 'vishwakarmaApp'
        
        if ($content -ne $original) {
            Set-Content -Path $_.FullName -Value $content -NoNewline
            $classCount++
        }
    } catch {}
}
Write-Host "  Updated: $classCount files" -ForegroundColor Gray
Write-Host ""

# Step 4: Update imports across ALL source files
Write-Host "[4/7] Updating imports across entire codebase..." -ForegroundColor Green
$importCount = 0
Get-ChildItem -Path "." -Recurse -Include *.kt,*.java | 
    Where-Object { $_.FullName -notlike "*\build\*" -and $_.FullName -notlike "*\.gradle\*" } | 
    ForEach-Object {
        try {
            $content = Get-Content $_.FullName -Raw -ErrorAction Stop
            $original = $content
            $content = $content -replace 'import app\.lawnchair\.', 'import com.vishwakarma.vlauncher.'
            if ($content -ne $original) {
                Set-Content -Path $_.FullName -Value $content -NoNewline
                $importCount++
            }
        } catch {}
    }
Write-Host "  Updated: $importCount files" -ForegroundColor Gray
Write-Host ""

# Step 5: Update XML resources
Write-Host "[5/7] Updating XML resource files..." -ForegroundColor Green
$xmlCount = 0
Get-ChildItem -Path "." -Recurse -Include *.xml | 
    Where-Object { $_.FullName -notlike "*\build\*" } | 
    ForEach-Object {
        try {
            $content = Get-Content $_.FullName -Raw -ErrorAction Stop
            $original = $content
            $content = $content -replace 'app\.lawnchair\.', 'com.vishwakarma.vlauncher.'
            $content = $content -replace 'Theme\.Lawnchair', 'Theme.Vishwakarma'
            if ($content -ne $original) {
                Set-Content -Path $_.FullName -Value $content -NoNewline
                $xmlCount++
            }
        } catch {}
    }
Write-Host "  Updated: $xmlCount files" -ForegroundColor Gray
Write-Host ""

# Step 6: Update class references in all Java/Kotlin files
Write-Host "[6/7] Updating class references across codebase..." -ForegroundColor Green
$refCount = 0
Get-ChildItem -Path "." -Recurse -Include *.kt,*.java | 
    Where-Object { $_.FullName -notlike "*\build\*" -and $_.FullName -notlike "*\.gradle\*" } | 
    ForEach-Object {
        try {
            $content = Get-Content $_.FullName -Raw -ErrorAction Stop
            $original = $content
            
            $content = $content -replace '\bLawnchairApp\b', 'VishwakarmaApp'
            $content = $content -replace '\bLawnchairLauncher\b', 'VishwakarmaLauncher'
            $content = $content -replace '\bLawnchairAccessibilityService\b', 'VishwakarmaAccessibilityService'
            $content = $content -replace '\blawnchairApp\b', 'vishwakarmaApp'
            $content = $content -replace 'config_recentsComponentName.*is not Lawnchair', 'config_recentsComponentName.*is not Vishwakarma'
            
            if ($content -ne $original) {
                Set-Content -Path $_.FullName -Value $content -NoNewline
                $refCount++
            }
        } catch {}
    }
Write-Host "  Updated: $refCount files" -ForegroundColor Gray
Write-Host ""

# Step 7: Remove old package directory
Write-Host "[7/7] Removing old package directory..." -ForegroundColor Green
if (Test-Path "lawnchair\src\app") {
    Remove-Item -Path "lawnchair\src\app" -Recurse -Force
    Write-Host "  Removed: lawnchair\src\app" -ForegroundColor Gray
}
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "REBRANDING COMPLETE!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Summary:" -ForegroundColor White
Write-Host "  Package declarations: $count files" -ForegroundColor Gray
Write-Host "  Files renamed: $renamed files" -ForegroundColor Gray
Write-Host "  Class names updated: $classCount files" -ForegroundColor Gray
Write-Host "  Imports updated: $importCount files" -ForegroundColor Gray
Write-Host "  XML resources: $xmlCount files" -ForegroundColor Gray
Write-Host "  References updated: $refCount files" -ForegroundColor Gray
Write-Host ""
Write-Host "Next: Build the project" -ForegroundColor Cyan
Write-Host "  .\gradlew assembleLawnWithQuickstepGithubDebug" -ForegroundColor White
Write-Host ""
