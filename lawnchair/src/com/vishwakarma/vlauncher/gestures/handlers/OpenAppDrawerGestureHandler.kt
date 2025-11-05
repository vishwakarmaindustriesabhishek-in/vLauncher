package com.vishwakarma.vlauncher.gestures.handlers

import android.content.Context
import com.vishwakarma.vlauncher.VishwakarmaLauncher
import com.vishwakarma.vlauncher.animateToAllApps

open class OpenAppDrawerGestureHandler(context: Context) : GestureHandler(context) {

    override suspend fun onTrigger(launcher: VishwakarmaLauncher) {
        launcher.animateToAllApps()
    }
}
