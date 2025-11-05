package app.lawnchair.compat

import android.os.Build
import androidx.annotation.ChecksSdkIntAtLeast
import com.vishwakarma.vlauncher.compatlib.ActivityManagerCompat
import com.vishwakarma.vlauncher.compatlib.ActivityOptionsCompat
import com.vishwakarma.vlauncher.compatlib.QuickstepCompatFactory
import com.vishwakarma.vlauncher.compatlib.RemoteTransitionCompat
import com.vishwakarma.vlauncher.compatlib.eleven.QuickstepCompatFactoryVR
import com.vishwakarma.vlauncher.compatlib.fifteen.QuickstepCompatFactoryVV
import com.vishwakarma.vlauncher.compatlib.fourteen.QuickstepCompatFactoryVU
import com.vishwakarma.vlauncher.compatlib.ten.QuickstepCompatFactoryVQ
import com.vishwakarma.vlauncher.compatlib.thirteen.QuickstepCompatFactoryVT
import com.vishwakarma.vlauncher.compatlib.twelve.QuickstepCompatFactoryVS

object LawnchairQuickstepCompat {

    @ChecksSdkIntAtLeast(api = Build.VERSION_CODES.Q)
    @JvmField
    val ATLEAST_Q: Boolean = Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q

    @ChecksSdkIntAtLeast(api = Build.VERSION_CODES.R)
    @JvmField
    val ATLEAST_R: Boolean = Build.VERSION.SDK_INT >= Build.VERSION_CODES.R

    @ChecksSdkIntAtLeast(api = Build.VERSION_CODES.S)
    @JvmField
    val ATLEAST_S: Boolean = Build.VERSION.SDK_INT >= Build.VERSION_CODES.S

    @ChecksSdkIntAtLeast(api = Build.VERSION_CODES.TIRAMISU)
    @JvmField
    val ATLEAST_T: Boolean = Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU

    @ChecksSdkIntAtLeast(api = Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    @JvmField
    val ATLEAST_U: Boolean = Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE

    @ChecksSdkIntAtLeast(api = Build.VERSION_CODES.VANILLA_ICE_CREAM)
    @JvmField
    val ATLEAST_V: Boolean = Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM

    @JvmStatic
    val factory: QuickstepCompatFactory = when {
        ATLEAST_V -> QuickstepCompatFactoryVV()
        ATLEAST_U -> QuickstepCompatFactoryVU()
        ATLEAST_T -> QuickstepCompatFactoryVT()
        ATLEAST_S -> QuickstepCompatFactoryVS()
        ATLEAST_R -> QuickstepCompatFactoryVR()
        ATLEAST_Q -> QuickstepCompatFactoryVQ()
        else -> error("Unsupported SDK version")
    }

    @JvmStatic
    val activityManagerCompat: ActivityManagerCompat = factory.activityManagerCompat

    @JvmStatic
    val activityOptionsCompat: ActivityOptionsCompat = factory.activityOptionsCompat

    @JvmStatic
    val remoteTransitionCompat: RemoteTransitionCompat = factory.remoteTransitionCompat
}
