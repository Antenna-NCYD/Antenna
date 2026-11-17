package net.ncyd.antenna;

import android.content.Context;
import android.net.wifi.WifiManager;
import android.os.Bundle;

import io.crates.keyring.Keyring;
import io.flutter.embedding.android.FlutterActivity;

public class MainActivity extends FlutterActivity {
    private static final String MULTICAST_LOCK_TAG = "antenna.local-discovery";

    private WifiManager.MulticastLock multicastLock;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        Keyring.Companion.initializeNdkContext(getApplicationContext());
        super.onCreate(savedInstanceState);
        acquireMulticastLock();
    }

    @Override
    protected void onDestroy() {
        releaseMulticastLock();
        super.onDestroy();
    }

    private void acquireMulticastLock() {
        WifiManager wifiManager =
                (WifiManager) getApplicationContext().getSystemService(Context.WIFI_SERVICE);
        if (wifiManager == null) {
            return;
        }
        multicastLock = wifiManager.createMulticastLock(MULTICAST_LOCK_TAG);
        multicastLock.setReferenceCounted(false);
        multicastLock.acquire();
    }

    private void releaseMulticastLock() {
        if (multicastLock != null && multicastLock.isHeld()) {
            multicastLock.release();
        }
        multicastLock = null;
    }
}
