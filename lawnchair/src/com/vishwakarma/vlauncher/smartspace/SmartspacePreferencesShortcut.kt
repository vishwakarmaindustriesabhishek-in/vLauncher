package com.vishwakarma.vlauncher.smartspace

import android.os.Bundle
import androidx.activity.ComponentActivity
import com.vishwakarma.vlauncher.ui.preferences.PreferenceActivity
import com.vishwakarma.vlauncher.ui.preferences.navigation.SmartspaceWidget

class SmartspacePreferencesShortcut : ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        startActivity(PreferenceActivity.createIntent(this, SmartspaceWidget))
        finish()
    }
}
