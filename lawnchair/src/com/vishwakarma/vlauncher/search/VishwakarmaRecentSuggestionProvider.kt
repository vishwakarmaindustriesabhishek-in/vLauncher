package com.vishwakarma.vlauncher.search

import android.content.SearchRecentSuggestionsProvider
import com.android.launcher3.BuildConfig

class VishwakarmaRecentSuggestionProvider : SearchRecentSuggestionsProvider() {
    companion object {
        const val AUTHORITY = BuildConfig.APPLICATION_ID + ".search.VishwakarmaRecentSuggestionProvider"
        const val MODE = DATABASE_MODE_QUERIES
    }

    init {
        setupSuggestions(AUTHORITY, MODE)
    }
}
