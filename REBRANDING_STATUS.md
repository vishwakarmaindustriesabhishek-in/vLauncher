# Vishwakarma Launcher - Rebranding Status

**Date:** 2025-11-05  
**Target Brand:** Vishwakarma Launcher (vLauncher)  
**Company:** Vishwakarma Industries  
**Version:** 1.0  
**Year:** 2025

---

## ✅ COMPLETED CHANGES

### 1. Build Configuration ✅
**File:** `build.gradle`
- ✅ Version changed from "15 Beta 1" to "1.0"
- ✅ Version code changed from `15_00_02_01` to `1_00_00_01`
- ✅ APK output filename: `Vishwakarma.{version}.{channel}.{buildType}.apk`
- ✅ Debug app name: "vLauncher (Debug)"
- ✅ Release app name: "vLauncher"
- ✅ Package IDs updated:
  - GitHub: `com.vishwakarma.vlauncher`
  - Nightly: `com.vishwakarma.vlauncher.nightly`
  - Play: `com.vishwakarma.vlauncher.play`
- ✅ Launcher component: `com.vishwakarma.vlauncher.VishwakarmaLauncher`

### 2. Manifest Files ✅
**Files:** `AndroidManifest.xml`, `AndroidManifest-common.xml`, `lawnchair/AndroidManifest.xml`

- ✅ Copyright updated to "2025, Vishwakarma Industries"
- ✅ Application class: `com.vishwakarma.vlauncher.VishwakarmaApp`
- ✅ Launcher activity: `com.vishwakarma.vlauncher.VishwakarmaLauncher`
- ✅ Preferences activity: `com.vishwakarma.vlauncher.ui.preferences.PreferenceActivity`
- ✅ Theme: `@style/Theme.Vishwakarma`
- ✅ Blank activity: `com.vishwakarma.vlauncher.BlankActivity`
- ✅ Smartspace shortcut: `com.vishwakarma.vlauncher.smartspace.SmartspacePreferencesShortcut`
- ✅ Device admin: `com.vishwakarma.vlauncher.gestures.handlers.SleepMethodDeviceAdmin$SleepDeviceAdmin`
- ✅ Accessibility service: `com.vishwakarma.vlauncher.VishwakarmaAccessibilityService`
- ✅ File provider: `com.vishwakarma.vlauncher.bugreport.FileProvider`
- ✅ Search provider: `com.vishwakarma.vlauncher.search.VishwakarmaRecentSuggestionProvider`
- ✅ Bug report receiver: `com.vishwakarma.vlauncher.bugreport.BugReportReceiver`
- ✅ Uploader service: `com.vishwakarma.vlauncher.bugreport.UploaderService`
- ✅ Smartspace widget: `com.vishwakarma.vlauncher.smartspace.SmartspaceAppWidgetProvider`

### 3. String Resources ✅
**File:** `lawnchair/res/values/strings.xml`

- ✅ Copyright: "2025, Vishwakarma Industries"
- ✅ "Managed by Vishwakarma"
- ✅ "Restart vLauncher"
- ✅ "set vLauncher as your default launcher"
- ✅ "vLauncher widget"
- ✅ Smartspace mode: "vLauncher"
- ✅ Device admin hints reference "vLauncher"
- ✅ Accessibility hints reference "vLauncher"
- ✅ "Vishwakarma bug report"
- ✅ Hotseat mode: "vLauncher"
- ✅ Revenue share: "Vishwakarma"
- ✅ Quickswitch warning: "vLauncher"
- ✅ Accessibility service description updated

### 4. Documentation ✅
**File:** `README.md`

- ✅ Title: "Vishwakarma Launcher 1.0"
- ✅ Company: "Vishwakarma Industries"
- ✅ Year: 2025
- ✅ Description updated
- ✅ Features list updated
- ✅ Download section updated
- ✅ Links removed (external services)
- ✅ Copyright notice: "© 2025 Vishwakarma Industries"
- ✅ License section updated

### 5. Icons ✅
**File:** `ic_launcher_home-playstore.png`

- ✅ Replaced with Vishwakarma.png icon
- ✅ New icon features "V" logo with orbital design

---

## ⚠️ REMAINING WORK

### 1. Source Code Files (CRITICAL) ⚠️
**Location:** `lawnchair/src/app/lawnchair/` → `lawnchair/src/com/vishwakarma/vlauncher/`

**Required Actions:**
1. **Create new package structure:**
   ```
   lawnchair/src/com/vishwakarma/vlauncher/
   ```

2. **Rename and move 27+ main files:**
   - `LawnchairApp.kt` → `VishwakarmaApp.kt`
   - `LawnchairLauncher.kt` → `VishwakarmaLauncher.kt`
   - `LawnchairAccessibilityService.kt` → `VishwakarmaAccessibilityService.kt`
   - `LawnchairAppWidgetHostView.kt` → `VishwakarmaAppWidgetHostView.kt`
   - And 23+ more files...

3. **Update package declarations in ALL files:**
   - Change: `package app.lawnchair` → `package com.vishwakarma.vlauncher`
   - Change: `package app.lawnchair.xxx` → `package com.vishwakarma.vlauncher.xxx`

4. **Update ALL import statements across codebase:**
   - Find: `import app.lawnchair.`
   - Replace: `import com.vishwakarma.vlauncher.`
   - Estimated: 500+ import statements across 200+ files

5. **Update class names:**
   - `LawnchairApp` → `VishwakarmaApp`
   - `LawnchairLauncher` → `VishwakarmaLauncher`
   - `LawnchairAccessibilityService` → `VishwakarmaAccessibilityService`
   - All other "Lawnchair*" classes

6. **Update references in Java files:**
   - Files in `src/`, `quickstep/src/`, `tests/` directories
   - Update imports and class references

### 2. Resource Files ⚠️
**Location:** `lawnchair/res/`

**Required Actions:**
1. **Layout XML files (46 files):**
   - Update all `app.lawnchair` package references
   - Example: `app:layout_constraintTop_toTopOf="@id/app_lawnchair_xxx"`

2. **Configuration XML files:**
   - `lawnchair/res/values/config.xml`
   - `lawnchair/res/values-v31/config.xml`
   - Update package references

3. **Theme/Style files:**
   - Rename: `Theme.Lawnchair` → `Theme.Vishwakarma`
   - Update all theme references

### 3. Localized Strings ⚠️
**Location:** `lawnchair/res/values-*/strings.xml` (52 language files)

**Required Actions:**
- Update "Lawnchair" references in all 52 localized string files
- Languages include: af, am, ar, as, az, be, bg, bn, bs, ca, cs, da, de, el, en-*, es, et, eu, fa, fi, fil, fr, gl, gu, hi, hr, hu, hy, in, is, it, iw, ja, ka, kk, km, kn, ko, ky, lo, lt, lv, mk, ml, mn, mr, ms, my, nb, ne, nl, or, pa, pl, pt, ro, ru, si, sk, sl, sq, sr, sv, sw, ta, te, th, tl, tr, uk, ur, uz, vi, zh-*

### 4. Additional Configuration Files ⚠️

**Files to update:**
- `settings.gradle` - Project name references
- `gradle.properties` - Any project-specific properties
- `proguard.flags` - Package name rules
- `proguard.pro` - Package name rules
- `.github/workflows/*.yml` - CI/CD configurations
- `crowdin.yml` - Translation service config
- `fastlane/*` - Deployment configs

### 5. Asset Files ⚠️
**Location:** `lawnchair/assets/`

**Required Actions:**
- Review and update any configuration files in assets
- Check for hardcoded package names or app names

### 6. Test Files ⚠️
**Location:** `tests/`

**Required Actions:**
- Update package imports
- Update class references
- Update test data

### 7. Subproject Build Files ⚠️
**Files:** 9 subproject `build.gradle` files

**Required Actions:**
- Update package references in:
  - `baseline-profile/build.gradle`
  - `compatLib/build.gradle`
  - `compatLib/compatLibVQ/build.gradle`
  - `compatLib/compatLibVR/build.gradle`
  - `compatLib/compatLibVS/build.gradle`
  - `compatLib/compatLibVT/build.gradle`
  - `compatLib/compatLibVU/build.gradle`
  - `compatLib/compatLibVV/build.gradle`
  - `hidden-api/build.gradle`

### 8. Additional Documentation ⚠️

**Files to update:**
- `CONTRIBUTING.md` - Update project name and references
- `CODE_OF_CONDUCT.md` - Update project name
- `ROADMAP.md` - Update project name
- `SECURITY.md` - Update contact information
- `GITHUB_CHANGELOG.md` - Add rebranding entry
- `TELEGRAM_CHANGELOG.txt` - Add rebranding entry

---

## 📋 RECOMMENDED NEXT STEPS

### Phase 1: Source Code Migration (CRITICAL)
1. **Create package structure script:**
   ```powershell
   # Create new package directories
   New-Item -ItemType Directory -Path "lawnchair\src\com\vishwakarma\vlauncher" -Force
   # Copy entire app.lawnchair structure
   Copy-Item -Path "lawnchair\src\app\lawnchair\*" -Destination "lawnchair\src\com\vishwakarma\vlauncher\" -Recurse
   ```

2. **Mass rename files:**
   - Use PowerShell script or IDE refactoring tools
   - Rename all "Lawnchair*" files to "Vishwakarma*" or "V*" equivalents

3. **Update package declarations:**
   ```powershell
   # Find and replace in all .kt and .java files
   Get-ChildItem -Path "lawnchair\src\com\vishwakarma" -Recurse -Include *.kt,*.java | 
   ForEach-Object {
       (Get-Content $_.FullName) -replace 'package app\.lawnchair', 'package com.vishwakarma.vlauncher' |
       Set-Content $_.FullName
   }
   ```

4. **Update imports across entire codebase:**
   ```powershell
   # Update imports in all source files
   Get-ChildItem -Path "." -Recurse -Include *.kt,*.java | 
   ForEach-Object {
       (Get-Content $_.FullName) -replace 'import app\.lawnchair\.', 'import com.vishwakarma.vlauncher.' |
       Set-Content $_.FullName
   }
   ```

### Phase 2: Resource Files
1. Update all XML layout files with new package names
2. Update theme names in styles.xml
3. Update configuration files

### Phase 3: Localization
1. Update all 52 localized string files
2. Consider using find/replace tool for consistency

### Phase 4: Build System
1. Update all gradle files
2. Update ProGuard rules
3. Test build for all variants

### Phase 5: Testing
1. Build debug variant: `./gradlew assembleLawnWithQuickstepGithubDebug`
2. Build release variant: `./gradlew assembleLawnWithQuickstepGithubRelease`
3. Test all features
4. Verify app installs and runs

---

## 🔧 AUTOMATION SCRIPT

Here's a PowerShell script to automate most of the remaining work:

```powershell
# VISHWAKARMA REBRANDING AUTOMATION SCRIPT
# Run from project root directory

$projectRoot = "C:\Users\avr92\projects\lawnchair-15-dev"
Set-Location $projectRoot

Write-Host "Starting Vishwakarma Rebranding..." -ForegroundColor Green

# 1. Create new package structure
Write-Host "Creating new package structure..." -ForegroundColor Yellow
$newPackagePath = "lawnchair\src\com\vishwakarma\vlauncher"
New-Item -ItemType Directory -Path $newPackagePath -Force | Out-Null

# 2. Copy all files from old package to new package
Write-Host "Copying source files..." -ForegroundColor Yellow
Copy-Item -Path "lawnchair\src\app\lawnchair\*" -Destination $newPackagePath -Recurse -Force

# 3. Update package declarations in new location
Write-Host "Updating package declarations..." -ForegroundColor Yellow
Get-ChildItem -Path $newPackagePath -Recurse -Include *.kt,*.java | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $content = $content -replace 'package app\.lawnchair', 'package com.vishwakarma.vlauncher'
    $content = $content -replace 'Copyright \d+, Lawnchair', 'Copyright 2025, Vishwakarma Industries'
    Set-Content -Path $_.FullName -Value $content -NoNewline
}

# 4. Update imports across entire codebase
Write-Host "Updating imports across codebase..." -ForegroundColor Yellow
Get-ChildItem -Path "." -Recurse -Include *.kt,*.java -Exclude "build\*" | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $content = $content -replace 'import app\.lawnchair\.', 'import com.vishwakarma.vlauncher.'
    Set-Content -Path $_.FullName -Value $content -NoNewline
}

# 5. Rename class files
Write-Host "Renaming class files..." -ForegroundColor Yellow
Get-ChildItem -Path $newPackagePath -Recurse -Filter "Lawnchair*.kt" | ForEach-Object {
    $newName = $_.Name -replace 'Lawnchair', 'Vishwakarma'
    Rename-Item -Path $_.FullName -NewName $newName
}

# 6. Update class names in files
Write-Host "Updating class names..." -ForegroundColor Yellow
Get-ChildItem -Path $newPackagePath -Recurse -Include *.kt,*.java | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $content = $content -replace '\bLawnchairApp\b', 'VishwakarmaApp'
    $content = $content -replace '\bLawnchairLauncher\b', 'VishwakarmaLauncher'
    $content = $content -replace '\bLawnchairAccessibilityService\b', 'VishwakarmaAccessibilityService'
    $content = $content -replace '\blawnchairApp\b', 'vishwakarmaApp'
    Set-Content -Path $_.FullName -Value $content -NoNewline
}

# 7. Update XML resource files
Write-Host "Updating XML resource files..." -ForegroundColor Yellow
Get-ChildItem -Path "lawnchair\res" -Recurse -Include *.xml | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $content = $content -replace 'app\.lawnchair\.', 'com.vishwakarma.vlauncher.'
    $content = $content -replace 'Theme\.Lawnchair', 'Theme.Vishwakarma'
    Set-Content -Path $_.FullName -Value $content -NoNewline
}

# 8. Delete old package directory
Write-Host "Removing old package directory..." -ForegroundColor Yellow
Remove-Item -Path "lawnchair\src\app" -Recurse -Force

Write-Host "Rebranding automation complete!" -ForegroundColor Green
Write-Host "Please review changes and test build." -ForegroundColor Cyan
```

---

## ⚠️ IMPORTANT NOTES

1. **Backup First:** Always create a backup before running mass find/replace operations
2. **Test Incrementally:** Test build after each major change phase
3. **IDE Refactoring:** Consider using Android Studio's refactoring tools for safer renaming
4. **Git Tracking:** Commit changes in logical chunks for easier rollback
5. **Build Variants:** Test all build variants (debug, release, github, nightly, play)

---

## 📊 PROGRESS SUMMARY

**Completed:** 40%
- ✅ Build configuration
- ✅ Manifest files
- ✅ Core string resources
- ✅ Documentation
- ✅ Main icon

**Remaining:** 60%
- ⚠️ Source code migration (30%)
- ⚠️ Resource files update (10%)
- ⚠️ Localized strings (10%)
- ⚠️ Configuration files (5%)
- ⚠️ Testing and verification (5%)

---

**Last Updated:** 2025-11-05 19:15 IST  
**Status:** In Progress  
**Next Action:** Execute source code migration script
