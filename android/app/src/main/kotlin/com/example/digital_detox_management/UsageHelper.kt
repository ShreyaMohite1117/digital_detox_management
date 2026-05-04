package com.example.digital_detox_management

import android.app.usage.UsageStats
import android.app.usage.UsageStatsManager
import android.content.Context
import java.util.*

object UsageHelper {

    fun getUsageSeconds(
        context: Context,
        packageName: String
    ): Int {

        val usm =
            context.getSystemService(Context.USAGE_STATS_SERVICE)
                    as UsageStatsManager

        val calendar = Calendar.getInstance()

        calendar.set(Calendar.HOUR_OF_DAY, 0)
        calendar.set(Calendar.MINUTE, 0)
        calendar.set(Calendar.SECOND, 0)

        val start = calendar.timeInMillis
        val end = System.currentTimeMillis()

        val stats: List<UsageStats>? =
            usm.queryUsageStats(
                UsageStatsManager.INTERVAL_DAILY,
                start,
                end
            )

        if (stats == null || stats.isEmpty()) {
            return 0
        }

        var totalTime = 0L

        for (usage in stats) {

            if (usage.packageName == packageName) {

                totalTime = usage.totalTimeInForeground
                break
            }
        }

        return (totalTime / 1000).toInt()
    }
}