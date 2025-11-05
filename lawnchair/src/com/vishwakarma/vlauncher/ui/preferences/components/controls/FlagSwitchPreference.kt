package com.vishwakarma.vlauncher.ui.preferences.components.controls

import androidx.compose.runtime.Composable
import com.vishwakarma.vlauncher.util.hasFlag
import com.vishwakarma.vlauncher.util.setFlag

@Composable
fun FlagSwitchPreference(
    flags: Int,
    setFlags: (Int) -> Unit,
    mask: Int,
    label: String,
    description: String? = null,
    enabled: Boolean = true,
    onClick: (() -> Unit)? = null,
) {
    SwitchPreference(
        checked = flags.hasFlag(mask),
        onCheckedChange = { setFlags(flags.setFlag(mask, it)) },
        label = label,
        description = description,
        onClick = onClick,
        enabled = enabled,
    )
}
