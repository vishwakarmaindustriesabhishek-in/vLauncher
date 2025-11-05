package com.vishwakarma.vlauncher.allapps.views

import android.content.Context
import android.util.AttributeSet
import com.vishwakarma.vlauncher.search.VishwakarmaSearchUiDelegate
import com.android.launcher3.allapps.LauncherAllAppsContainerView

class SearchContainerView(context: Context?, attrs: AttributeSet?) : LauncherAllAppsContainerView(context, attrs) {

    override fun createSearchUiDelegate() = VishwakarmaSearchUiDelegate(this)
}
