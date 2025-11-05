package app.lawnchair.compatlib.eleven;

import androidx.annotation.NonNull;
import androidx.annotation.RequiresApi;
import com.vishwakarma.vlauncher.compatlib.ActivityManagerCompat;
import com.vishwakarma.vlauncher.compatlib.ActivityOptionsCompat;
import com.vishwakarma.vlauncher.compatlib.ten.QuickstepCompatFactoryVQ;

@RequiresApi(30)
public class QuickstepCompatFactoryVR extends QuickstepCompatFactoryVQ {

    @NonNull
    @Override
    public ActivityManagerCompat getActivityManagerCompat() {
        return new ActivityManagerCompatVR();
    }

    @NonNull
    @Override
    public ActivityOptionsCompat getActivityOptionsCompat() {
        return new ActivityOptionsCompatVR();
    }
}
