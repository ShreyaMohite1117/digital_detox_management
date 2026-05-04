package com.example.digital_detox_management

import android.content.Intent
import android.os.Build
import androidx.annotation.RequiresApi
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL = "digital_detox/usage"

    @RequiresApi(Build.VERSION_CODES.LOLLIPOP)
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->

            when (call.method) {

                /// GET APP USAGE
                "getUsageSeconds" -> {

                    val pkg = call.arguments as String

                    val seconds =
                        UsageHelper.getUsageSeconds(this, pkg)

                    result.success(seconds)
                }

                /// SAVE APP LIMIT
                "setLimit" -> {

                    val data = call.arguments as Map<*, *>

                    val pkg = data["package"] as String
                    val limit = data["minutes"] as Int

                    getSharedPreferences("limits", MODE_PRIVATE)
                        .edit()
                        .putInt(pkg, limit)
                        .apply()

                    result.success(null)
                }

                /// GET SAVED LIMIT
                "getLimit" -> {

                    val pkg = call.arguments as String

                    val limit =
                        getSharedPreferences("limits", MODE_PRIVATE)
                            .getInt(pkg, 0)

                    result.success(limit)
                }

                /// START MONITOR SERVICE
                "startMonitoring" -> {

                    val intent =
                        Intent(this, UsageMonitorService::class.java)

                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        startForegroundService(intent)
                    } else {
                        startService(intent)
                    }

                    result.success(null)
                }

                else -> result.notImplemented()
            }
        }
    }
}