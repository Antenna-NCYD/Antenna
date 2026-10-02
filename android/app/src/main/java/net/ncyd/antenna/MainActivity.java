package net.ncyd.antenna;

import android.os.Bundle;

import io.crates.keyring.Keyring;
import io.flutter.embedding.android.FlutterActivity;

public class MainActivity extends FlutterActivity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        Keyring.Companion.initializeNdkContext(getApplicationContext());
        super.onCreate(savedInstanceState);
    }
}
