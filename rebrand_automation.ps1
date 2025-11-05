# VISHWAKARMA LAUNCHER - COMPLETE REBRANDING AUTOMATION SCRIPT
# Copyright 2025, Vishwakarma Industries
# 
# This script automates the rebranding from Lawnchair to Vishwakarma Launcher
# Run from project root directory with PowerShell

param(
    [switch]$DryRun = $false,
    [switch]$SkipBackup = $false
)

$ErrorActionPreference = "Stop"
$projectRoot = "C:\Users\avr92\projects\lawnchair-15-dev"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "VISHWAKARMA LAUNCHER REBRANDING SCRIPT" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if ($DryRun) {
    Write-Host "[DRY RUN MODE] No changes will be made" -ForegroundColor Yellow
    Write-Host ""
}

Set-Location $projectRoot

# Create backup
if (-not $SkipBackup -and -not $DryRun) {
    Write-Host "[1/10] Creating backup..." -ForegroundColor Green
    $backupPath = "$projectRoot\_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"
    Write-Host "Backup location: $backupPath" -ForegroundColor Gray
    
    # Backup critical directories
    Copy-Item -Path "lawnchair\src" -Destination "$backupPath\src" -Recurse -Force
    Copy-Item -Path "lawnchair\res" -Destination "$backupPath\res" -Recurse -Force
    Copy-Item -Path "build.gradle" -Destination "$backupPath\" -Force
    
    Write-Host "✓ Backup created successfully" -ForegroundColor Green
    Write-Host ""
} else {
    Write-Host "[1/10] Skipping backup..." -ForegroundColor Yellow
    Write-Host ""
}

# Create new package structure
Write-Host "[2/10] Creating new package structure..." -ForegroundColor Green
$newPackagePath = "lawnchair\src\com\vishwakarma\vlauncher"

if (-not $DryRun) {
    New-Item -ItemType Directory -Path $newPackagePath -Force | Out-Null
    Write-Host "✓ Created: $newPackagePath" -ForegroundColor Gray
} else {
    Write-Host "[DRY RUN] Would create: $newPackagePath" -ForegroundColor Yellow
}
Write-Host ""

# Copy source files
Write-Host "[3/10] Copying source files to new package..." -ForegroundColor Green
$oldPackagePath = "lawnchair\src\app\lawnchair"

if (Test-Path $oldPackagePath) {
    if (-not $DryRun) {
        Copy-Item -Path "$oldPackagePath\*" -Destination $newPackagePath -Recurse -Force
        $fileCount = (Get-ChildItem -Path $newPackagePath -Recurse -File).Count
        Write-Host "✓ Copied $fileCount files" -ForegroundColor Gray
    } else {
        $fileCount = (Get-ChildItem -Path $oldPackagePath -Recurse -File).Count
        Write-Host "[DRY RUN] Would copy $fileCount files" -ForegroundColor Yellow
    }
} else {
    Write-Host "⚠ Old package path not found: $oldPackagePath" -ForegroundColor Yellow
}
Write-Host ""

# Update package declarations in new location
Write-Host "[4/10] Updating package declarations..." -ForegroundColor Green
$packageUpdates = 0

Get-ChildItem -Path $newPackagePath -Recurse -Include *.kt,*.java -ErrorAction SilentlyContinue | ForEach-Object {
    if (-not $DryRun) {
        $content = Get-Content $_.FullName -Raw
        $originalContent = $content
        
        $content = $content -replace 'package app\.lawnchair', 'package com.vishwakarma.vlauncher'
        $content = $content -replace 'Copyright \d+, Lawnchair', 'Copyright 2025, Vishwakarma Industries'
        $content = $content -replace 'Copyright \(c\) \d+, Lawnchair', 'Copyright (c) 2025, Vishwakarma Industries'
        
        if ($content -ne $originalContent) {
            Set-Content -Path $_.FullName -Value $content -NoNewline
            $packageUpdates++
        }
    } else {
        $packageUpdates++
    }
}

Write-Host "✓ Updated $packageUpdates files" -ForegroundColor Gray
Write-Host ""

# Update imports across entire codebase
Write-Host "[5/10] Updating imports across codebase..." -ForegroundColor Green
$importUpdates = 0

Get-ChildItem -Path "." -Recurse -Include *.kt,*.java | 
    Where-Object { $_.FullName -notlike "*\build\*" -and $_.FullName -notlike "*\.gradle\*" } | 
    ForEach-Object {
        if (-not $DryRun) {
            $content = Get-Content $_.FullName -Raw
            $originalContent = $content
            
            $content = $content -replace 'import app\.lawnchair\.', 'import com.vishwakarma.vlauncher.'
            
            if ($content -ne $originalContent) {
                Set-Content -Path $_.FullName -Value $content -NoNewline
                $importUpdates++
            }
        } else {
            $content = Get-Content $_.FullName -Raw
            if ($content -match 'import app\.lawnchair\.') {
                $importUpdates++
            }
        }
    }

Write-Host "✓ Updated imports in $importUpdates files" -ForegroundColor Gray
Write-Host ""

# Rename class files
Write-Host "[6/10] Renaming class files..." -ForegroundColor Green
$renamedFiles = 0

Get-ChildItem -Path $newPackagePath -Recurse -Filter "Lawnchair*.kt" -ErrorAction SilentlyContinue | ForEach-Object {
    $newName = $_.Name -replace 'Lawnchair', 'Vishwakarma'
    
    if (-not $DryRun) {
        Rename-Item -Path $_.FullName -NewName $newName -Force
        Write-Host "  Renamed: $($_.Name) → $newName" -ForegroundColor Gray
        $renamedFiles++
    } else {
        Write-Host "[DRY RUN] Would rename: $($_.Name) → $newName" -ForegroundColor Yellow
        $renamedFiles++
    }
}

Write-Host "✓ Renamed $renamedFiles files" -ForegroundColor Gray
Write-Host ""

# Update class names in files
Write-Host "[7/10] Updating class names in source files..." -ForegroundColor Green
$classUpdates = 0

Get-ChildItem -Path "." -Recurse -Include *.kt,*.java | 
    Where-Object { $_.FullName -notlike "*\build\*" -and $_.FullName -notlike "*\.gradle\*" } | 
    ForEach-Object {
        if (-not $DryRun) {
            $content = Get-Content $_.FullName -Raw
            $originalContent = $content
            
            # Update class names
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
            
            # Update variable names
            $content = $content -replace '\blawnchairApp\b', 'vishwakarmaApp'
            
            if ($content -ne $originalContent) {
                Set-Content -Path $_.FullName -Value $content -NoNewline
                $classUpdates++
            }
        }
    }

Write-Host "✓ Updated class names in $classUpdates files" -ForegroundColor Gray
Write-Host ""

# Update XML resource files
Write-Host "[8/10] Updating XML resource files..." -ForegroundColor Green
$xmlUpdates = 0

Get-ChildItem -Path "lawnchair\res" -Recurse -Include *.xml -ErrorAction SilentlyContinue | ForEach-Object {
    if (-not $DryRun) {
        $content = Get-Content $_.FullName -Raw
        $originalContent = $content
        
        $content = $content -replace 'app\.lawnchair\.', 'com.vishwakarma.vlauncher.'
        $content = $content -replace 'Theme\.Lawnchair', 'Theme.Vishwakarma'
        
        if ($content -ne $originalContent) {
            Set-Content -Path $_.FullName -Value $content -NoNewline
            $xmlUpdates++
        }
    }
}

Write-Host "✓ Updated $xmlUpdates XML files" -ForegroundColor Gray
Write-Host ""

# Update other resource files
Write-Host "[9/10] Updating other resource files..." -ForegroundColor Green

if (-not $DryRun) {
    # Update res XML files in main res directory
    Get-ChildItem -Path "res" -Recurse -Include *.xml -ErrorAction SilentlyContinue | ForEach-Object {
        $content = Get-Content $_.FullName -Raw
        $originalContent = $content
        
        $content = $content -replace 'app\.lawnchair\.', 'com.vishwakarma.vlauncher.'
        
        if ($content -ne $originalContent) {
            Set-Content -Path $_.FullName -Value $content -NoNewline
        }
    }
    
    # Update quickstep manifest
    if (Test-Path "quickstep\AndroidManifest-launcher.xml") {
        $content = Get-Content "quickstep\AndroidManifest-launcher.xml" -Raw
        $content = $content -replace 'app\.lawnchair\.', 'com.vishwakarma.vlauncher.'
        Set-Content -Path "quickstep\AndroidManifest-launcher.xml" -Value $content -NoNewline
    }
}

Write-Host "✓ Updated additional resource files" -ForegroundColor Gray
Write-Host ""

# Remove old package directory
Write-Host "[10/10] Cleaning up old package directory..." -ForegroundColor Green

if (-not $DryRun) {
    if (Test-Path "lawnchair\src\app") {
        Remove-Item -Path "lawnchair\src\app" -Recurse -Force
        Write-Host "✓ Removed old package directory" -ForegroundColor Gray
    }
} else {
    Write-Host "[DRY RUN] Would remove: lawnchair\src\app" -ForegroundColor Yellow
}
Write-Host ""

# Summary
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "REBRANDING COMPLETE!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Summary:" -ForegroundColor White
Write-Host "  • Package declarations updated: $packageUpdates files" -ForegroundColor Gray
Write-Host "  • Import statements updated: $importUpdates files" -ForegroundColor Gray
Write-Host "  • Class files renamed: $renamedFiles files" -ForegroundColor Gray
Write-Host "  • Class names updated: $classUpdates files" -ForegroundColor Gray
Write-Host "  • XML resources updated: $xmlUpdates files" -ForegroundColor Gray
Write-Host ""

if ($DryRun) {
    Write-Host "This was a DRY RUN. No changes were made." -ForegroundColor Yellow
    Write-Host "Run without -DryRun parameter to apply changes." -ForegroundColor Yellow
} else {
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "  1. Review the changes with: git status" -ForegroundColor White
    Write-Host "  2. Test build: .\gradlew assembleLawnWithQuickstepGithubDebug" -ForegroundColor White
    Write-Host "  3. If successful, commit: git add . && git commit -m 'Rebrand to Vishwakarma'" -ForegroundColor White
    Write-Host ""
    Write-Host "Backup location: $backupPath" -ForegroundColor Gray
}

Write-Host ""
Write-Host "© 2025 Vishwakarma Industries" -ForegroundColor Cyan
