package io.github.solid89.purlswordtangle;

import android.graphics.Color;
import android.os.Bundle;
import android.view.View;
import android.webkit.WebView;
import androidx.activity.EdgeToEdge;
import androidx.activity.SystemBarStyle;
import androidx.core.graphics.Insets;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import com.getcapacitor.BridgeActivity;
import com.getcapacitor.WebViewListener;
import java.util.Locale;

/** The game fills the whole screen on every Android version, and is told how much the clock and the home bar cover. */
public class MainActivity extends BridgeActivity {

    private int top = 0, bottom = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        EdgeToEdge.enable(this, SystemBarStyle.dark(Color.TRANSPARENT), SystemBarStyle.dark(Color.TRANSPARENT));
        super.onCreate(savedInstanceState);
        View all = findViewById(android.R.id.content);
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

    private void tell() {
        if (getBridge() == null || getBridge().getWebView() == null) return;
        String set = "document.documentElement.style.setProperty('--safe-area-inset-%s','%dpx');";
        String script = String.format(Locale.US, set + set + "dispatchEvent(new Event('resize'))", "top", top, "bottom", bottom);
        getBridge().getWebView().evaluateJavascript(script, null);
    }
}
