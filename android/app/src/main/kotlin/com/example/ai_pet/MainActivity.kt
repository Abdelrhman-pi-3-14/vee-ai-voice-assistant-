package com.example.ai_pet

import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity

class MainActivity: FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            try {
                val splashScreenClass = Class.forName("android.window.SplashScreen")
                val field = splashScreenClass.getDeclaredField("mView")
                field.isAccessible = true
                field.set(null, null)
            } catch (_: Exception) { }
        }
        super.onCreate(savedInstanceState)
    }
}
