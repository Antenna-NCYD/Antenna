package io.crates.keyring;

import android.content.Context;

public final class Keyring {
    static {
        System.loadLibrary("rust_lib_antenna");
    }

    public static final Companion Companion = new Companion();

    private Keyring() {
    }

    public static final class Companion {
        private Companion() {
        }

        public native void initializeNdkContext(Context context);
    }
}
