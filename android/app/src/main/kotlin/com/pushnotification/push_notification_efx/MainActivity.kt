package com.pushnotification.push_notification_efx

import com.google.firebase.installations.FirebaseInstallations
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.pushnotification.push_notification_efx/fid"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "getFid") {
                // Native Firebase Installations call built into firebase_core
                FirebaseInstallations.getInstance().id.addOnCompleteListener { task ->
                    if (task.isSuccessful) {
                        result.success(task.result)
                    } else {
                        result.error("UNAVAILABLE", "Firebase Installation ID unavailable", task.exception?.message)
                    }
                }
            } else {
                result.notImplemented()
            }
        }
    }
}
