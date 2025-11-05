package com.vishwakarma.vlauncher.gestures.handlers

import android.content.Context
import com.vishwakarma.vlauncher.VishwakarmaLauncher
import com.vishwakarma.vlauncher.preferences2.PreferenceManager2
import com.vishwakarma.vlauncher.qsb.LawnQsbLayout

class OpenSearchGestureHandler(context: Context) : GestureHandler(context) {

    override suspend fun onTrigger(launcher: VishwakarmaLauncher) {
        val prefs = PreferenceManager2.getInstance(launcher)
        val searchProvider = LawnQsbLayout.getSearchProvider(launcher, prefs)
        searchProvider.launch(launcher)
    }
}
