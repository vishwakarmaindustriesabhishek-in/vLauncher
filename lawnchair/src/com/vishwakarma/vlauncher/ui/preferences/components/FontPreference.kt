package com.vishwakarma.vlauncher.ui.preferences.components

import androidx.compose.foundation.clickable
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import com.vishwakarma.vlauncher.preferences.BasePreferenceManager
import com.vishwakarma.vlauncher.preferences.getAdapter
import com.vishwakarma.vlauncher.ui.preferences.LocalNavController
import com.vishwakarma.vlauncher.ui.preferences.components.layout.PreferenceTemplate
import com.vishwakarma.vlauncher.ui.preferences.navigation.GeneralFontSelection

@Composable
fun FontPreference(
    fontPref: BasePreferenceManager.FontPref,
    label: String,
    modifier: Modifier = Modifier,
) {
    val navController = LocalNavController.current

    PreferenceTemplate(
        title = { Text(text = label) },
        description = {
            val font = fontPref.getAdapter().state.value
            Text(
                text = font.fullDisplayName,
                fontFamily = font.composeFontFamily,
            )
        },
        modifier = modifier
            .clickable { navController.navigate(route = GeneralFontSelection(fontPref.key)) },
    )
}
