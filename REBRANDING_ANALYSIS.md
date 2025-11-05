# Lawnchair 15 - Rebranding Analysis

**Date:** 2025-11-05  
**Project:** Lawnchair 15 Dev Branch  
**Purpose:** Complete analysis of all files for rebranding task

---

## Project Overview

**Current Brand:** Lawnchair  
**Current Package:** app.lawnchair  
**Current Version:** 15.0 Beta 1  
**Base:** Android Launcher3 (Android 15)

---

## Key Branding Elements Found

### 1. Application Identifiers

#### Package Names (build.gradle)
- **GitHub Channel:** `app.lawnchair` (line 281)
- **Nightly Channel:** `app.lawnchair.nightly` (line 286)
- **Play Store Channel:** `app.lawnchair.play` (line 291)

#### Application Names
- **Release:** "Lawnchair" (build.gradle line 251)
- **Debug:** "Lawnchair (Debug)" (build.gradle line 247)

#### Main Classes
- **Application:** `app.lawnchair.LawnchairApp`
- **Launcher Activity:** `app.lawnchair.LawnchairLauncher`
- **Accessibility Service:** `app.lawnchair.LawnchairAccessibilityService`

---

### 2. Core Configuration Files

#### Build Configuration
- **File:** `build.gradle`
  - Version: 15.0 Beta 1 (line 148)
  - Version Code: 15_00_02_01 (line 160)
  - Output filename pattern: "Lawnchair.{version}.{channel}.{buildType}.apk" (line 176)
  - Namespace: "com.android.launcher3" (line 156)

#### Manifest Files
1. **AndroidManifest.xml** - Main launcher manifest
   - Application name: `app.lawnchair.LawnchairApp`
   - Launcher activity: `app.lawnchair.LawnchairLauncher`
   - Icon: `@drawable/ic_launcher_home`

2. **AndroidManifest-common.xml** - Common manifest entries
   - Backup agent: `com.android.launcher3.LauncherBackupAgent`
   - Application name: `app.lawnchair.LawnchairApp`

3. **lawnchair/AndroidManifest.xml** - Lawnchair-specific manifest
   - Preferences activity: `app.lawnchair.ui.preferences.PreferenceActivity`
   - Device admin: `app.lawnchair.gestures.handlers.SleepMethodDeviceAdmin$SleepDeviceAdmin`
   - File provider: `app.lawnchair.bugreport.FileProvider`
   - Search provider: `app.lawnchair.search.LawnchairRecentSuggestionProvider`
   - Bug report receiver: `app.lawnchair.bugreport.BugReportReceiver`
   - Uploader service: `app.lawnchair.bugreport.UploaderService`
   - Smartspace widget: `app.lawnchair.smartspace.SmartspaceAppWidgetProvider`

---

### 3. String Resources

**File:** `lawnchair/res/values/strings.xml` (891 lines)

#### Key Branding Strings
- Line 76: `managed_by_lawnchair` - "Managed by Lawnchair"
- Line 188: `debug_restart_launcher` - "Restart Lawnchair"
- Line 226: `set_default_launcher_tip` - "...set Lawnchair as your default launcher"
- Line 442: `smartspace_widget_toggle_description` - "...Lawnchair widget"
- Line 446: `smartspace_mode_lawnchair` - "Lawnchair"
- Line 532: `dt2s_admin_hint` - "...set Lawnchair as a device admin app"
- Line 537: `dt2s_a11y_hint` - "...turn on the Lawnchair accessibility service"
- Line 540: `recents_a11y_hint` - "...turn on the Lawnchair accessibility service"
- Line 547: `lawnchair_bug_report` - "Lawnchair bug report"
- Line 634: `hotseat_mode_lawnchair` - "Lawnchair"
- Line 687: `search_provider_sponsored_description` - "...helps support Lawnchair"
- Line 731: `quickswitch_ignored_warning` - "...Lawnchair isn't set as the Recents screen provider"

---

### 4. Documentation Files

#### README.md
- Title: "Lawnchair 15"
- Description: "Lawnchair is a free, open-source home app for Android"
- Links to:
  - GitHub: LawnchairLauncher/lawnchair
  - Website: lawnchair.app
  - Play Store: app.lawnchair.play
  - Telegram: @lawnchairci, @lccommunity
  - Discord: discord.gg/3x8qNWxgGZ
  - Twitter/X: @lawnchairapp
  - OpenCollective: opencollective.com/lawnchair
  - Crowdin: lawnchair.crowdin.com/lawnchair

#### Other Documentation
- **CONTRIBUTING.md** - Contributing guidelines
- **CODE_OF_CONDUCT.md** - Code of conduct
- **ROADMAP.md** - Project roadmap
- **SECURITY.md** - Security policy
- **LICENSE.txt** - Apache 2.0 license
- **GITHUB_CHANGELOG.md** - GitHub changelog
- **TELEGRAM_CHANGELOG.txt** - Telegram changelog

---

### 5. Source Code Files (Kotlin/Java)

#### Main Application Classes (27 Lawnchair*.kt files found)
Located in: `lawnchair/src/app/lawnchair/`

1. **LawnchairApp.kt** - Main application class
2. **LawnchairLauncher.kt** - Main launcher activity
3. **LawnchairAccessibilityService.kt** - Accessibility service
4. **LawnchairAppWidgetHostView.kt** - Widget host view
5. **LawnchairLayoutFactory.kt** - Layout factory
6. **LawnchairProcessInitializer.kt** - Process initializer

#### Feature-Specific Classes
- **allapps/LawnchairAlphabeticalAppsList.kt** - App drawer
- **backup/LawnchairBackup.kt** - Backup functionality
- **bugreport/LawnchairBugReporter.kt** - Bug reporting
- **factory/LawnchairWidgetHolder.kt** - Widget management
- **icons/LawnchairIconProvider.kt** - Icon provider
- **overview/LawnchairOverviewActionsView.kt** - Overview actions
- **search/LawnchairRecentSuggestionProvider.kt** - Search suggestions
- **search/LawnchairSearchAdapterProvider.kt** - Search adapter
- **search/LawnchairSearchUiDelegate.kt** - Search UI
- **search/algorithms/** - 4 search algorithm implementations
- **ui/popup/LawnchairPopupDialog.kt** - Popup dialogs
- **ui/popup/LawnchairShortcut.kt** - Shortcuts
- **ui/preferences/about/LawnchairLink.kt** - About links
- **util/LawnchairLockedStateController.kt** - Lock state
- **util/LawnchairUtils.kt** - Utilities
- **util/LawnchairWindowManagerProxy.kt** - Window manager
- **views/LawnchairFloatingSurfaceView.kt** - Floating views
- **views/LawnchairScrimView.kt** - Scrim views

---

### 6. Resource Files

#### Layouts (46 files with "app.lawnchair" references)
- Search containers and result layouts
- Smartspace layouts
- Overview actions
- Widget layouts

#### Configuration Files
- `lawnchair/res/values/config.xml` - Configuration values
- `lawnchair/res/values-v31/config.xml` - Android 12+ config

#### XML Resources
- `lawnchair/res/xml/smartspace_appwidget_info.xml` - Widget info
- `lawnchair/res/xml/accessibility_service_config.xml` - A11y config
- `lawnchair/res/xml/sleep_policy.xml` - Device admin policy
- `lawnchair/res/xml/provider_paths.xml` - File provider paths

---

### 7. Assets and Icons

#### Launcher Icon
- **File:** `ic_launcher_home-playstore.png` (159KB)
- Referenced in manifests as `@drawable/ic_launcher_home`

#### Additional Assets
- **Directory:** `lawnchair/assets/` (34 items)
- Contains fonts, configurations, and other resources

---

### 8. Build System Files

#### Gradle Files
- **build.gradle** - Main build configuration
- **settings.gradle** - Project settings
- **gradle.properties** - Gradle properties
- **gradle/** - Gradle wrapper

#### Subproject Build Files
All contain "app.lawnchair" references:
- baseline-profile/build.gradle
- compatLib/build.gradle
- compatLib/compatLibVQ/build.gradle
- compatLib/compatLibVR/build.gradle
- compatLib/compatLibVS/build.gradle
- compatLib/compatLibVT/build.gradle
- compatLib/compatLibVU/build.gradle
- compatLib/compatLibVV/build.gradle
- hidden-api/build.gradle

---

### 9. CI/CD and Automation

#### GitHub Actions
- **Directory:** `.github/` (15 items)
- Workflows for CI/CD, releases, and automation

#### Scripts
- **ci.py** - CI script
- **fill_screens.py** - Screen filling script

#### Fastlane
- **Directory:** `fastlane/` (2 items)
- App deployment automation

---

### 10. Additional Branding Touchpoints

#### Crowdin Integration
- **File:** `crowdin.yml`
- Translation management

#### ProGuard Configuration
- **proguard.flags** - ProGuard rules
- **proguard.pro** - Additional ProGuard config

#### Version Control
- **.gitignore** - Git ignore rules
- **.gitmodules** - Git submodules
- **.gitattributes** - Git attributes

---

## Rebranding Checklist

### Critical Files (Must Change)
- [ ] Package names in build.gradle (3 flavors)
- [ ] Application class name and references
- [ ] Launcher activity name and references
- [ ] All manifest files (3 files)
- [ ] String resources (lawnchair/res/values/strings.xml)
- [ ] All Kotlin/Java class names with "Lawnchair" prefix (27+ files)
- [ ] README.md and documentation
- [ ] Launcher icon (ic_launcher_home-playstore.png)

### Important Files (Should Change)
- [ ] All layout XML files with package references
- [ ] Configuration XML files
- [ ] Build script references
- [ ] CI/CD configuration
- [ ] Fastlane configuration
- [ ] Crowdin configuration

### Optional Files (Consider Changing)
- [ ] Git repository references
- [ ] Social media links
- [ ] Support/donation links
- [ ] License file (if changing copyright holder)

---

## Package Structure

```
app.lawnchair
├── LawnchairApp
├── LawnchairLauncher
├── LawnchairAccessibilityService
├── allapps/
├── backup/
├── bugreport/
├── deck/
├── factory/
├── gestures/
├── icons/
├── nexuslauncher/
├── overview/
├── preferences/
├── preferences2/
├── search/
├── smartspace/
├── ui/
├── util/
└── views/
```

---

## Notes for Rebranding

1. **Package Name Changes:**
   - All Java/Kotlin imports must be updated
   - Manifest package declarations must be updated
   - Build configuration must be updated
   - Resource references must be updated

2. **Class Name Changes:**
   - 27+ files with "Lawnchair" prefix in filename
   - Hundreds of references in other files
   - Must maintain inheritance and interface implementations

3. **String Resources:**
   - 891 lines in main strings.xml
   - 52+ localized string files
   - User-facing text must be updated

4. **Documentation:**
   - All markdown files
   - Code comments
   - License headers

5. **External References:**
   - GitHub repository URLs
   - Website URLs
   - Social media handles
   - App store identifiers

6. **Build Artifacts:**
   - APK naming convention
   - Version naming
   - Signing configuration

---

## Estimated Scope

- **Files to modify:** 200+ files
- **Lines of code:** 10,000+ lines
- **String resources:** 52 language files
- **Documentation:** 8 markdown files
- **Configuration:** 15+ build/config files

---

## Recommendations

1. **Use Find & Replace Carefully:**
   - Create backup before starting
   - Use case-sensitive search
   - Test after each major change

2. **Maintain Compatibility:**
   - Keep Android Launcher3 base intact
   - Preserve AOSP license headers
   - Maintain QuickSwitch compatibility

3. **Test Thoroughly:**
   - Build all variants (github, nightly, play)
   - Test all build types (debug, release)
   - Verify all features work

4. **Update Incrementally:**
   - Start with package names
   - Then class names
   - Then resources
   - Finally documentation

---

**End of Analysis**
