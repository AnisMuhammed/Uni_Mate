package com.example.uni_mate

import android.app.NotificationChannel
import android.app.NotificationManager
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        createNotificationsChannel()
    }

    /**
     * Android 8+ needs a channel before a notification can be displayed.
     * The id matches `config/firebase.php` and the manifest meta-data.
     */
    private fun createNotificationsChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return

        val channel = NotificationChannel(
            "unimate_default",
            "إشعارات UniMate",
            NotificationManager.IMPORTANCE_HIGH
        ).apply {
            description = "إعلانات الجامعة والتنبيهات"
            enableVibration(true)
            setShowBadge(true)
        }

        getSystemService(NotificationManager::class.java)
            ?.createNotificationChannel(channel)
    }
}
