package io.github.solid89.purlswordtangle;

import com.getcapacitor.Plugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;
import com.getcapacitor.annotation.CapacitorPlugin;

/** Lets the game say that its first screen is drawn, so Purl can step aside. */
@CapacitorPlugin(name = "Opening")
public class OpeningPlugin extends Plugin {

    @PluginMethod
    public void done(PluginCall call) {
        getActivity().runOnUiThread(() -> ((MainActivity) getActivity()).uncover());
        call.resolve();
    }
}
