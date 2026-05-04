package com.example.digital_detox_management

import android.app.*
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import androidx.core.app.NotificationCompat

class UsageMonitorService : Service() {

    private val handler = Handler(Looper.getMainLooper())

    private val checkInterval = 60000L

    private val notifiedApps = HashSet<String>()

    private val checkRunnable = object : Runnable {
        override fun run() {
            checkLimits()
            handler.postDelayed(this, checkInterval)
        }
    }

    override fun onCreate() {
        super.onCreate()
        createChannels()
    }

    override fun onStartCommand(
        intent: Intent?,
        flags: Int,
        startId: Int
    ): Int {

        startForeground(
            1,
            createForegroundNotification()
        )

        handler.post(checkRunnable)

        return START_STICKY
    }

    override fun onDestroy() {
        handler.removeCallbacks(checkRunnable)
        super.onDestroy()
    }

    /// CHECK LIMITS
    private fun checkLimits() {

        val prefs =
            getSharedPreferences("limits", MODE_PRIVATE)

        prefs.all.forEach { entry ->

            val pkg = entry.key
            val limitMinutes = entry.value as Int

            val usedSeconds =
                UsageHelper.getUsageSeconds(this, pkg)

            val usedMinutes = usedSeconds / 60

            if (usedMinutes >= limitMinutes) {

                if (!notifiedApps.contains(pkg)) {

                    showLimitNotification(pkg)

                    notifiedApps.add(pkg)
                }
            }
        }
    }

    /// SHOW LIMIT NOTIFICATION
    private fun showLimitNotification(pkg: String) {

        val notification =
            NotificationCompat.Builder(this, "limit_alerts")
                .setSmallIcon(R.mipmap.ic_launcher)
                .setContentTitle("App limit reached")
                .setContentText("You have exceeded usage for $pkg")
                .setPriority(NotificationCompat.PRIORITY_HIGH)
                .setAutoCancel(true)
                .build()

        val manager =
            getSystemService(Context.NOTIFICATION_SERVICE)
                    as NotificationManager

        manager.notify(pkg.hashCode(), notification)
    }

    /// FOREGROUND SERVICE
    private fun createForegroundNotification(): Notification {

        return NotificationCompat.Builder(this, "monitoring")
            .setSmallIcon(R.mipmap.ic_launcher)
            .setContentTitle("Digital Detox Running")
            .setContentText("Monitoring app usage")
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .build()
    }

    /// CREATE CHANNELS
    private fun createChannels() {

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {

            val monitorChannel =
                NotificationChannel(
                    "monitoring",
                    "Usage Monitoring",
                    NotificationManager.IMPORTANCE_LOW
                )

            val limitChannel =
                NotificationChannel(
                    "limit_alerts",
                    "Usage Limit Alerts",
                    NotificationManager.IMPORTANCE_HIGH
                )

            val manager =
                getSystemService(Context.NOTIFICATION_SERVICE)
                        as NotificationManager

            manager.createNotificationChannel(monitorChannel)
            manager.createNotificationChannel(limitChannel)
        }
    }

    override fun onBind(intent: Intent?): IBinder? {
        return null
    }
}