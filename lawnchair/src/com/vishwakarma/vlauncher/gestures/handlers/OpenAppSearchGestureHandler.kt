package com.vishwakarma.vlauncher.gestures.handlers

import android.content.Context
import com.vishwakarma.vlauncher.VishwakarmaLauncher

class OpenAppSearchGestureHandler(context: Context) : OpenAppDrawerGestureHandler(context) {

    override suspend fun onTrigger(launcher: VishwakarmaLauncher) {
        super.onTrigger(launcher)
        launcher.appsView.searchUiManager.editText?.showKeyboard()
    }
}
