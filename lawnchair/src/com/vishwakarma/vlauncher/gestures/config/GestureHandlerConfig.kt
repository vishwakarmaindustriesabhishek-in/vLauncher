package com.vishwakarma.vlauncher.gestures.config

import android.content.Context
import com.vishwakarma.vlauncher.gestures.handlers.GestureHandler
import com.vishwakarma.vlauncher.gestures.handlers.NoOpGestureHandler
import com.vishwakarma.vlauncher.gestures.handlers.OpenAppDrawerGestureHandler
import com.vishwakarma.vlauncher.gestures.handlers.OpenAppGestureHandler
import com.vishwakarma.vlauncher.gestures.handlers.OpenAppSearchGestureHandler
import com.vishwakarma.vlauncher.gestures.handlers.OpenAppTarget
import com.vishwakarma.vlauncher.gestures.handlers.OpenAssistantHandler
import com.vishwakarma.vlauncher.gestures.handlers.OpenNotificationsHandler
import com.vishwakarma.vlauncher.gestures.handlers.OpenSearchGestureHandler
import com.vishwakarma.vlauncher.gestures.handlers.RecentsGestureHandler
import com.vishwakarma.vlauncher.gestures.handlers.SleepGestureHandler
import com.android.launcher3.R
import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable
import kotlinx.serialization.Transient

@Serializable
sealed class GestureHandlerConfig {

    abstract fun getLabel(context: Context): String
    abstract fun createHandler(context: Context): GestureHandler

    @Serializable
    sealed class Simple(
        val labelRes: Int,
        @Transient private val creator: (Context) -> GestureHandler = {
            throw IllegalArgumentException("default creator not supported")
        },
    ) : GestureHandlerConfig() {
        override fun getLabel(context: Context) = context.getString(labelRes)
        override fun createHandler(context: Context) = creator(context)
    }

    @Serializable
    @SerialName("noOp")
    data object NoOp : Simple(R.string.gesture_handler_no_op, ::NoOpGestureHandler)

    @Serializable
    @SerialName("sleep")
    data object Sleep : Simple(R.string.gesture_handler_sleep, ::SleepGestureHandler)

    @Serializable
    @SerialName("recents")
    data object Recents : Simple(R.string.gesture_handler_recents, ::RecentsGestureHandler)

    @Serializable
    @SerialName("openNotificationdata")
    data object OpenNotifications : Simple(R.string.gesture_handler_open_notifications, ::OpenNotificationsHandler)

    @Serializable
    @SerialName("openAppDrawer")
    data object OpenAppDrawer : Simple(R.string.gesture_handler_open_app_drawer, ::OpenAppDrawerGestureHandler)

    @Serializable
    @SerialName("openAppSearch")
    data object OpenAppSearch : Simple(R.string.gesture_handler_open_app_search, ::OpenAppSearchGestureHandler)

    @Serializable
    @SerialName("openSearch")
    data object OpenSearch : Simple(R.string.gesture_handler_open_search, ::OpenSearchGestureHandler)

    @Serializable
    @SerialName("openAssistant")
    data object OpenAssistant : Simple(R.string.gesture_handler_open_assistant, ::OpenAssistantHandler)

    @Serializable
    @SerialName("openApp")
    data class OpenApp(val appName: String, val target: OpenAppTarget) : GestureHandlerConfig() {
        override fun getLabel(context: Context) = context.getString(R.string.gesture_handler_open_app_config, appName)
        override fun createHandler(context: Context) = OpenAppGestureHandler(context, target)
    }
}
