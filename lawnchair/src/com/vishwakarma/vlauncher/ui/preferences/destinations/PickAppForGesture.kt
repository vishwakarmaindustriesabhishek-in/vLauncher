package com.vishwakarma.vlauncher.ui.preferences.destinations

import android.app.Activity
import android.content.Intent
import androidx.compose.animation.Crossfade
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import com.vishwakarma.vlauncher.gestures.config.GestureHandlerConfig
import com.vishwakarma.vlauncher.gestures.handlers.OpenAppTarget
import com.vishwakarma.vlauncher.ui.preferences.LocalIsExpandedScreen
import com.vishwakarma.vlauncher.ui.preferences.components.AppItem
import com.vishwakarma.vlauncher.ui.preferences.components.AppItemPlaceholder
import com.vishwakarma.vlauncher.ui.preferences.components.layout.PreferenceLazyColumn
import com.vishwakarma.vlauncher.ui.preferences.components.layout.PreferenceScaffold
import com.vishwakarma.vlauncher.ui.preferences.components.layout.preferenceGroupItems
import com.vishwakarma.vlauncher.util.App
import com.vishwakarma.vlauncher.util.appsState
import com.vishwakarma.vlauncher.util.kotlinxJson
import com.android.launcher3.R
import kotlinx.serialization.encodeToString

@Composable
fun PickAppForGesture() {
    val apps by appsState()
    val state = rememberLazyListState()

    val activity = LocalContext.current as Activity
    fun onSelectApp(app: App) {
        val config: GestureHandlerConfig = GestureHandlerConfig.OpenApp(
            appName = app.label,
            target = OpenAppTarget.App(app.key),
        )
        val configString = kotlinxJson.encodeToString(config)
        activity.setResult(Activity.RESULT_OK, Intent().putExtra("config", configString))
        activity.finish()
    }

    PreferenceScaffold(
        label = stringResource(id = R.string.pick_app_for_gesture),
        isExpandedScreen = LocalIsExpandedScreen.current,
    ) {
        Crossfade(targetState = apps.isNotEmpty(), label = "") { present ->
            if (present) {
                PreferenceLazyColumn(it, state = state) {
                    preferenceGroupItems(
                        items = apps,
                        isFirstChild = true,
                    ) { _, app ->
                        AppItem(
                            app = app,
                            onClick = { onSelectApp(app) },
                        )
                    }
                }
            } else {
                PreferenceLazyColumn(it, enabled = false) {
                    preferenceGroupItems(
                        count = 20,
                        isFirstChild = true,
                    ) {
                        AppItemPlaceholder()
                    }
                }
            }
        }
    }
}
