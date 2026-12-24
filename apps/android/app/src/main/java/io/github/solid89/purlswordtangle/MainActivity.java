package io.github.solid89.purlswordtangle;

import android.content.pm.ActivityInfo;
import android.content.res.Configuration;
import android.graphics.Color;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.activity.EdgeToEdge;
import androidx.activity.SystemBarStyle;
import androidx.core.graphics.Insets;
import androidx.core.splashscreen.SplashScreen;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import com.getcapacitor.BridgeActivity;
import com.getcapacitor.WebViewListener;
import java.util.Locale;

/** The game fills the whole screen on every Android version, and is told how much the clock and the home bar cover. */
public class MainActivity extends BridgeActivity {

    private int top = 0, bottom = 0;
    private View cover;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        SplashScreen.installSplashScreen(this);
        registerPlugin(OpeningPlugin.class);
        turn(getResources().getConfiguration());
        super.onCreate(savedInstanceState);
        // only now: before this the app does not have its own look yet, and Android would add a title bar
        EdgeToEdge.enable(this, SystemBarStyle.dark(Color.TRANSPARENT), SystemBarStyle.dark(Color.TRANSPARENT));
        ViewGroup all = findViewById(android.R.id.content);
        cover(all);
        ViewCompat.setOnApplyWindowInsetsListener(all, (v, insets) -> {
            Insets edge = insets.getInsets(WindowInsetsCompat.Type.systemBars() | WindowInsetsCompat.Type.displayCutout());
            float density = getResources().getDisplayMetrics().density;
            top = (int) Math.ceil(edge.top / density);
            bottom = (int) Math.ceil(edge.bottom / density);
            tell();
            return WindowInsetsCompat.CONSUMED;
        });
        getBridge()
            .addWebViewListener(
                new WebViewListener() {
                    @Override
                    public void onPageLoaded(WebView view) {
                        tell();
                    }
                }
            );
    }

    /** A phone stays upright; a tablet, or a folding phone that is open, may be turned. */
    private void turn(Configuration now) {
        setRequestedOrientation(now.smallestScreenWidthDp < 500 ? ActivityInfo.SCREEN_ORIENTATION_PORTRAIT : ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED);
    }

    @Override
    public void onConfigurationChanged(Configuration now) {
        super.onConfigurationChanged(now);
        turn(now);
    }

    /** Purl, exactly where Android's own opening screen shows them, over the game while it draws itself for the first time. */
    private void cover(ViewGroup all) {
        FrameLayout sheet = new FrameLayout(this);
        sheet.setBackgroundResource(R.color.ic_launcher_background);
        sheet.setClickable(true);
        ImageView purl = new ImageView(this);
        purl.setImageResource(R.drawable.purl_open);
        int size = Math.round(288 * getResources().getDisplayMetrics().density);
        sheet.addView(purl, new FrameLayout.LayoutParams(size, size, Gravity.CENTER));
        all.addView(sheet, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        cover = sheet;
        sheet.postDelayed(this::uncover, 12000); // never in the way for good
    }

    void uncover() {
        if (cover == null) return;
        View sheet = cover;
        cover = null;
        sheet.animate().alpha(0).setDuration(260).withEndAction(() -> ((ViewGroup) sheet.getParent()).removeView(sheet));
    }

    private void tell() {
        if (getBridge() == null || getBridge().getWebView() == null) return;
        String set = "document.documentElement.style.setProperty('--safe-area-inset-%s','%dpx');";
        String script = String.format(Locale.US, set + set + "dispatchEvent(new Event('resize'))", "top", top, "bottom", bottom);
        getBridge().getWebView().evaluateJavascript(script, null);
    }
}
