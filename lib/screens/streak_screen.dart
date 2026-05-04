// // // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // //
// // // // // // // // // class StreakScreen extends StatefulWidget {
// // // // // // // // //   const StreakScreen({super.key});
// // // // // // // // //
// // // // // // // // //   @override
// // // // // // // // //   State<StreakScreen> createState() => _StreakScreenState();
// // // // // // // // // }
// // // // // // // // //
// // // // // // // // // class _StreakScreenState extends State<StreakScreen> {
// // // // // // // // //
// // // // // // // // //   int streak = 5;
// // // // // // // // //
// // // // // // // // //   void increaseStreak(){
// // // // // // // // //     setState(() {
// // // // // // // // //       streak++;
// // // // // // // // //     });
// // // // // // // // //   }
// // // // // // // // //
// // // // // // // // //   @override
// // // // // // // // //   Widget build(BuildContext context) {
// // // // // // // // //
// // // // // // // // //     return Scaffold(
// // // // // // // // //       appBar: AppBar(title: const Text("Focus Streak")),
// // // // // // // // //
// // // // // // // // //       body: Center(
// // // // // // // // //         child: Column(
// // // // // // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // // //           children: [
// // // // // // // // //
// // // // // // // // //             Text("🔥 $streak Days",
// // // // // // // // //                 style: const TextStyle(fontSize:32,fontWeight:FontWeight.bold)
// // // // // // // // //             ),
// // // // // // // // //
// // // // // // // // //             const SizedBox(height:20),
// // // // // // // // //
// // // // // // // // //             ElevatedButton(
// // // // // // // // //               onPressed: increaseStreak,
// // // // // // // // //               child: const Text("Complete Focus Day"),
// // // // // // // // //             )
// // // // // // // // //           ],
// // // // // // // // //         ),
// // // // // // // // //       ),
// // // // // // // // //     );
// // // // // // // // //   }
// // // // // // // // // }
// // // // // // // // import 'package:flutter/material.dart';
// // // // // // // // import 'package:shared_preferences/shared_preferences.dart';
// // // // // // // // import 'package:usage_stats/usage_stats.dart';
// // // // // // // //
// // // // // // // // class StreakScreen extends StatefulWidget {
// // // // // // // //   const StreakScreen({super.key});
// // // // // // // //
// // // // // // // //   @override
// // // // // // // //   State<StreakScreen> createState() => _StreakScreenState();
// // // // // // // // }
// // // // // // // //
// // // // // // // // class _StreakScreenState extends State<StreakScreen> {
// // // // // // // //
// // // // // // // //   int streak = 0;
// // // // // // // //   bool loading = true;
// // // // // // // //
// // // // // // // //   double todayFocusMinutes = 0;
// // // // // // // //
// // // // // // // //   @override
// // // // // // // //   void initState() {
// // // // // // // //     super.initState();
// // // // // // // //     loadStreak();
// // // // // // // //     checkTodayUsage();
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   /// LOAD SAVED STREAK
// // // // // // // //   Future<void> loadStreak() async {
// // // // // // // //
// // // // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // // // //
// // // // // // // //     setState(() {
// // // // // // // //       streak = prefs.getInt("focus_streak") ?? 0;
// // // // // // // //     });
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   /// SAVE STREAK
// // // // // // // //   Future<void> saveStreak() async {
// // // // // // // //
// // // // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // // // //
// // // // // // // //     prefs.setInt("focus_streak", streak);
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   /// CHECK TODAY PHONE USAGE
// // // // // // // //   Future<void> checkTodayUsage() async {
// // // // // // // //
// // // // // // // //     try {
// // // // // // // //
// // // // // // // //       DateTime end = DateTime.now();
// // // // // // // //       DateTime start = DateTime(end.year,end.month,end.day);
// // // // // // // //
// // // // // // // //       List<UsageInfo> usage =
// // // // // // // //       await UsageStats.queryUsageStats(start,end);
// // // // // // // //
// // // // // // // //       int totalMs = 0;
// // // // // // // //
// // // // // // // //       for(var app in usage){
// // // // // // // //
// // // // // // // //         int ms = int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // // // // // // //
// // // // // // // //         totalMs += ms;
// // // // // // // //       }
// // // // // // // //
// // // // // // // //       setState(() {
// // // // // // // //         todayFocusMinutes = totalMs / 60000;
// // // // // // // //         loading = false;
// // // // // // // //       });
// // // // // // // //
// // // // // // // //     } catch(e){
// // // // // // // //
// // // // // // // //       setState(() {
// // // // // // // //         loading = false;
// // // // // // // //       });
// // // // // // // //     }
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   /// COMPLETE FOCUS DAY
// // // // // // // //   void completeFocusDay(){
// // // // // // // //
// // // // // // // //     if(todayFocusMinutes < 30){
// // // // // // // //
// // // // // // // //       ScaffoldMessenger.of(context).showSnackBar(
// // // // // // // //         const SnackBar(
// // // // // // // //           content: Text("Use focus mode at least 30 minutes to earn streak"),
// // // // // // // //         ),
// // // // // // // //       );
// // // // // // // //
// // // // // // // //       return;
// // // // // // // //     }
// // // // // // // //
// // // // // // // //     setState(() {
// // // // // // // //       streak++;
// // // // // // // //     });
// // // // // // // //
// // // // // // // //     saveStreak();
// // // // // // // //
// // // // // // // //     ScaffoldMessenger.of(context).showSnackBar(
// // // // // // // //       const SnackBar(
// // // // // // // //         content: Text("🔥 Streak Increased! Great job staying focused."),
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   /// RESET STREAK
// // // // // // // //   void resetStreak(){
// // // // // // // //
// // // // // // // //     setState(() {
// // // // // // // //       streak = 0;
// // // // // // // //     });
// // // // // // // //
// // // // // // // //     saveStreak();
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   Widget buildStreakCalendar(){
// // // // // // // //
// // // // // // // //     List<bool> last7 = List.generate(7, (i) => i < streak);
// // // // // // // //
// // // // // // // //     return Row(
// // // // // // // //       mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // //       children: List.generate(7,(i){
// // // // // // // //
// // // // // // // //         return Container(
// // // // // // // //           margin: const EdgeInsets.symmetric(horizontal:6),
// // // // // // // //           width:40,
// // // // // // // //           height:40,
// // // // // // // //
// // // // // // // //           decoration: BoxDecoration(
// // // // // // // //             color: last7[i] ? Colors.deepPurple : Colors.grey.shade300,
// // // // // // // //             borderRadius: BorderRadius.circular(8),
// // // // // // // //           ),
// // // // // // // //
// // // // // // // //           child: Icon(
// // // // // // // //             last7[i] ? Icons.local_fire_department : Icons.circle,
// // // // // // // //             color: Colors.white,
// // // // // // // //           ),
// // // // // // // //         );
// // // // // // // //       }),
// // // // // // // //     );
// // // // // // // //   }
// // // // // // // //
// // // // // // // //   @override
// // // // // // // //   Widget build(BuildContext context) {
// // // // // // // //
// // // // // // // //     return Scaffold(
// // // // // // // //
// // // // // // // //       appBar: AppBar(
// // // // // // // //         title: const Text("Focus Streak"),
// // // // // // // //         centerTitle: true,
// // // // // // // //       ),
// // // // // // // //
// // // // // // // //       body: loading
// // // // // // // //           ? const Center(child: CircularProgressIndicator())
// // // // // // // //           : Padding(
// // // // // // // //         padding: const EdgeInsets.all(20),
// // // // // // // //
// // // // // // // //         child: Column(
// // // // // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // // // // //
// // // // // // // //           children: [
// // // // // // // //
// // // // // // // //             /// STREAK NUMBER
// // // // // // // //             Text(
// // // // // // // //               "🔥 $streak Day Streak",
// // // // // // // //               style: const TextStyle(
// // // // // // // //                 fontSize:32,
// // // // // // // //                 fontWeight:FontWeight.bold,
// // // // // // // //               ),
// // // // // // // //             ),
// // // // // // // //
// // // // // // // //             const SizedBox(height:20),
// // // // // // // //
// // // // // // // //             /// CALENDAR STYLE STREAK
// // // // // // // //             buildStreakCalendar(),
// // // // // // // //
// // // // // // // //             const SizedBox(height:30),
// // // // // // // //
// // // // // // // //             /// TODAY FOCUS TIME
// // // // // // // //             Card(
// // // // // // // //               child: ListTile(
// // // // // // // //                 leading: const Icon(Icons.timer),
// // // // // // // //                 title: const Text("Today's Phone Usage"),
// // // // // // // //                 trailing: Text(
// // // // // // // //                   "${todayFocusMinutes.toStringAsFixed(0)} min",
// // // // // // // //                   style: const TextStyle(fontWeight: FontWeight.bold),
// // // // // // // //                 ),
// // // // // // // //               ),
// // // // // // // //             ),
// // // // // // // //
// // // // // // // //             const SizedBox(height:30),
// // // // // // // //
// // // // // // // //             /// COMPLETE DAY
// // // // // // // //             ElevatedButton.icon(
// // // // // // // //               onPressed: completeFocusDay,
// // // // // // // //               icon: const Icon(Icons.check),
// // // // // // // //               label: const Text("Complete Focus Day"),
// // // // // // // //             ),
// // // // // // // //
// // // // // // // //             const SizedBox(height:10),
// // // // // // // //
// // // // // // // //             /// RESET BUTTON
// // // // // // // //             ElevatedButton.icon(
// // // // // // // //               onPressed: resetStreak,
// // // // // // // //               icon: const Icon(Icons.refresh),
// // // // // // // //               label: const Text("Reset Streak"),
// // // // // // // //             ),
// // // // // // // //
// // // // // // // //             const SizedBox(height:20),
// // // // // // // //
// // // // // // // //             /// MOTIVATION
// // // // // // // //             const Text(
// // // // // // // //               "Stay focused every day to grow your streak 🔥",
// // // // // // // //               textAlign: TextAlign.center,
// // // // // // // //               style: TextStyle(fontSize:16),
// // // // // // // //             ),
// // // // // // // //
// // // // // // // //           ],
// // // // // // // //         ),
// // // // // // // //       ),
// // // // // // // //     );
// // // // // // // //   }
// // // // // // // // }
// // // // // // // import 'package:flutter/material.dart';
// // // // // // // import 'package:shared_preferences/shared_preferences.dart';
// // // // // // // import 'package:usage_stats/usage_stats.dart';
// // // // // // //
// // // // // // // class StreakScreen extends StatefulWidget {
// // // // // // //   const StreakScreen({super.key});
// // // // // // //
// // // // // // //   @override
// // // // // // //   State<StreakScreen> createState() => _StreakScreenState();
// // // // // // // }
// // // // // // //
// // // // // // // class _StreakScreenState extends State<StreakScreen> {
// // // // // // //
// // // // // // //   int currentStreak = 0;
// // // // // // //   int longestStreak = 0;
// // // // // // //
// // // // // // //   bool loading = true;
// // // // // // //
// // // // // // //   double todayUsageMinutes = 0;
// // // // // // //
// // // // // // //   @override
// // // // // // //   void initState() {
// // // // // // //     super.initState();
// // // // // // //     initStreak();
// // // // // // //   }
// // // // // // //
// // // // // // //   Future<void> initStreak() async {
// // // // // // //     await loadStreak();
// // // // // // //     await checkTodayUsage();
// // // // // // //     await updateStreakLogic();
// // // // // // //
// // // // // // //     setState(() {
// // // // // // //       loading = false;
// // // // // // //     });
// // // // // // //   }
// // // // // // //
// // // // // // //   /// LOAD STREAK
// // // // // // //   Future<void> loadStreak() async {
// // // // // // //
// // // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // // //
// // // // // // //     currentStreak = prefs.getInt("current_streak") ?? 0;
// // // // // // //     longestStreak = prefs.getInt("longest_streak") ?? 0;
// // // // // // //   }
// // // // // // //
// // // // // // //   /// SAVE STREAK
// // // // // // //   Future<void> saveStreak() async {
// // // // // // //
// // // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // // //
// // // // // // //     prefs.setInt("current_streak", currentStreak);
// // // // // // //     prefs.setInt("longest_streak", longestStreak);
// // // // // // //   }
// // // // // // //
// // // // // // //   /// CHECK TODAY PHONE USAGE
// // // // // // //   Future<void> checkTodayUsage() async {
// // // // // // //
// // // // // // //     try {
// // // // // // //
// // // // // // //       DateTime end = DateTime.now();
// // // // // // //       DateTime start = DateTime(end.year,end.month,end.day);
// // // // // // //
// // // // // // //       List<UsageInfo> usage =
// // // // // // //       await UsageStats.queryUsageStats(start,end);
// // // // // // //
// // // // // // //       int totalMs = 0;
// // // // // // //
// // // // // // //       for(var app in usage){
// // // // // // //
// // // // // // //         int ms = int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // // // // // //
// // // // // // //         totalMs += ms;
// // // // // // //       }
// // // // // // //
// // // // // // //       todayUsageMinutes = totalMs / 60000;
// // // // // // //
// // // // // // //     } catch(e){
// // // // // // //       debugPrint(e.toString());
// // // // // // //     }
// // // // // // //   }
// // // // // // //
// // // // // // //   /// STREAK LOGIC
// // // // // // //   Future<void> updateStreakLogic() async {
// // // // // // //
// // // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // // //
// // // // // // //     String today = DateTime.now().toIso8601String().substring(0,10);
// // // // // // //
// // // // // // //     String? lastDate = prefs.getString("last_streak_date");
// // // // // // //
// // // // // // //     /// If user already counted today
// // // // // // //     if(lastDate == today) return;
// // // // // // //
// // // // // // //     if(todayUsageMinutes >= 25){
// // // // // // //
// // // // // // //       currentStreak++;
// // // // // // //
// // // // // // //       if(currentStreak > longestStreak){
// // // // // // //         longestStreak = currentStreak;
// // // // // // //       }
// // // // // // //
// // // // // // //       prefs.setString("last_streak_date", today);
// // // // // // //
// // // // // // //       saveStreak();
// // // // // // //
// // // // // // //     }else{
// // // // // // //
// // // // // // //       currentStreak = 0;
// // // // // // //       saveStreak();
// // // // // // //     }
// // // // // // //   }
// // // // // // //
// // // // // // //   /// WEEK CALENDAR UI
// // // // // // //   Widget streakCalendar(){
// // // // // // //
// // // // // // //     List<bool> days = List.generate(7,(i)=> i < currentStreak);
// // // // // // //
// // // // // // //     return Row(
// // // // // // //       mainAxisAlignment: MainAxisAlignment.center,
// // // // // // //       children: List.generate(7,(i){
// // // // // // //
// // // // // // //         return Container(
// // // // // // //
// // // // // // //           margin: const EdgeInsets.symmetric(horizontal:6),
// // // // // // //           width:40,
// // // // // // //           height:40,
// // // // // // //
// // // // // // //           decoration: BoxDecoration(
// // // // // // //             color: days[i] ? Colors.deepPurple : Colors.grey.shade300,
// // // // // // //             borderRadius: BorderRadius.circular(10),
// // // // // // //           ),
// // // // // // //
// // // // // // //           child: Icon(
// // // // // // //             days[i]
// // // // // // //                 ? Icons.local_fire_department
// // // // // // //                 : Icons.circle,
// // // // // // //             color: Colors.white,
// // // // // // //           ),
// // // // // // //         );
// // // // // // //
// // // // // // //       }),
// // // // // // //     );
// // // // // // //   }
// // // // // // //
// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //
// // // // // // //     return Scaffold(
// // // // // // //
// // // // // // //       appBar: AppBar(
// // // // // // //         title: const Text("Focus Streak"),
// // // // // // //         centerTitle: true,
// // // // // // //       ),
// // // // // // //
// // // // // // //       body: loading
// // // // // // //           ? const Center(child:CircularProgressIndicator())
// // // // // // //           : Padding(
// // // // // // //         padding: const EdgeInsets.all(20),
// // // // // // //
// // // // // // //         child: Column(
// // // // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // // // //
// // // // // // //           children: [
// // // // // // //
// // // // // // //             /// CURRENT STREAK
// // // // // // //             Text(
// // // // // // //               "🔥 $currentStreak Day Streak",
// // // // // // //               style: const TextStyle(
// // // // // // //                 fontSize:34,
// // // // // // //                 fontWeight:FontWeight.bold,
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //
// // // // // // //             const SizedBox(height:20),
// // // // // // //
// // // // // // //             /// LONGEST STREAK
// // // // // // //             Text(
// // // // // // //               "🏆 Longest Streak: $longestStreak days",
// // // // // // //               style: const TextStyle(fontSize:18),
// // // // // // //             ),
// // // // // // //
// // // // // // //             const SizedBox(height:30),
// // // // // // //
// // // // // // //             /// CALENDAR
// // // // // // //             streakCalendar(),
// // // // // // //
// // // // // // //             const SizedBox(height:40),
// // // // // // //
// // // // // // //             /// TODAY USAGE
// // // // // // //             Card(
// // // // // // //               child: ListTile(
// // // // // // //                 leading: const Icon(Icons.timer),
// // // // // // //                 title: const Text("Today's Phone Usage"),
// // // // // // //                 trailing: Text(
// // // // // // //                   "${todayUsageMinutes.toStringAsFixed(0)} min",
// // // // // // //                   style: const TextStyle(
// // // // // // //                       fontWeight: FontWeight.bold),
// // // // // // //                 ),
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //
// // // // // // //             const SizedBox(height:20),
// // // // // // //
// // // // // // //             const Text(
// // // // // // //               "Complete 25 minutes focus daily to grow your streak 🔥",
// // // // // // //               textAlign: TextAlign.center,
// // // // // // //               style: TextStyle(fontSize:16),
// // // // // // //             ),
// // // // // // //
// // // // // // //           ],
// // // // // // //         ),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }
// // // // // // // }
// // // // // // import 'package:flutter/material.dart';
// // // // // // import 'package:usage_stats/usage_stats.dart';
// // // // // // import 'package:shared_preferences/shared_preferences.dart';
// // // // // //
// // // // // // class StreakScreen extends StatefulWidget {
// // // // // //   const StreakScreen({super.key});
// // // // // //
// // // // // //   @override
// // // // // //   State<StreakScreen> createState() => _StreakScreenState();
// // // // // // }
// // // // // //
// // // // // // class _StreakScreenState extends State<StreakScreen> {
// // // // // //
// // // // // //   int streak = 0;
// // // // // //   int coins = 0;
// // // // // //
// // // // // //   double todayUsageHours = 0;
// // // // // //
// // // // // //   bool loading = true;
// // // // // //
// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();
// // // // // //     initSystem();
// // // // // //   }
// // // // // //
// // // // // //   /// INIT
// // // // // //   Future<void> initSystem() async {
// // // // // //
// // // // // //     await loadData();
// // // // // //     await checkTodayUsage();
// // // // // //     await updateStreak();
// // // // // //
// // // // // //     setState(() {
// // // // // //       loading = false;
// // // // // //     });
// // // // // //   }
// // // // // //
// // // // // //   /// LOAD DATA
// // // // // //   Future<void> loadData() async {
// // // // // //
// // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // //
// // // // // //     streak = prefs.getInt("streak") ?? 0;
// // // // // //     coins = prefs.getInt("coins") ?? 0;
// // // // // //   }
// // // // // //
// // // // // //   /// SAVE DATA
// // // // // //   Future<void> saveData() async {
// // // // // //
// // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // //
// // // // // //     prefs.setInt("streak", streak);
// // // // // //     prefs.setInt("coins", coins);
// // // // // //   }
// // // // // //
// // // // // //   /// CHECK PHONE USAGE
// // // // // //   Future<void> checkTodayUsage() async {
// // // // // //
// // // // // //     try {
// // // // // //
// // // // // //       DateTime end = DateTime.now();
// // // // // //       DateTime start = DateTime(end.year,end.month,end.day);
// // // // // //
// // // // // //       List<UsageInfo> usage =
// // // // // //       await UsageStats.queryUsageStats(start,end);
// // // // // //
// // // // // //       int totalMs = 0;
// // // // // //
// // // // // //       for(var app in usage){
// // // // // //
// // // // // //         int ms = int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // // // // //
// // // // // //         totalMs += ms;
// // // // // //       }
// // // // // //
// // // // // //       todayUsageHours = totalMs / 3600000;
// // // // // //
// // // // // //     } catch(e){
// // // // // //       debugPrint(e.toString());
// // // // // //     }
// // // // // //   }
// // // // // //
// // // // // //   /// STREAK RULE
// // // // // //   Future<void> updateStreak() async {
// // // // // //
// // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // //
// // // // // //     String today = DateTime.now().toIso8601String().substring(0,10);
// // // // // //     String? lastDate = prefs.getString("lastDate");
// // // // // //
// // // // // //     if(lastDate == today) return;
// // // // // //
// // // // // //     if(todayUsageHours <= 10){
// // // // // //
// // // // // //       streak++;
// // // // // //
// // // // // //       /// coin reward every 2 streaks
// // // // // //       if(streak % 2 == 0){
// // // // // //         coins++;
// // // // // //       }
// // // // // //
// // // // // //       prefs.setString("lastDate", today);
// // // // // //
// // // // // //     }else{
// // // // // //
// // // // // //       /// streak breaks
// // // // // //       streak = 0;
// // // // // //     }
// // // // // //
// // // // // //     saveData();
// // // // // //   }
// // // // // //
// // // // // //   /// RESET STREAK
// // // // // //   void resetStreak(){
// // // // // //
// // // // // //     setState(() {
// // // // // //       streak = 0;
// // // // // //     });
// // // // // //
// // // // // //     saveData();
// // // // // //   }
// // // // // //
// // // // // //   /// STREAK VISUAL
// // // // // //   Widget streakRow(){
// // // // // //
// // // // // //     List<bool> days = List.generate(7,(i)=> i < streak);
// // // // // //
// // // // // //     return Row(
// // // // // //       mainAxisAlignment: MainAxisAlignment.center,
// // // // // //       children: List.generate(7,(i){
// // // // // //
// // // // // //         return Container(
// // // // // //           margin: const EdgeInsets.symmetric(horizontal:6),
// // // // // //           width:40,
// // // // // //           height:40,
// // // // // //
// // // // // //           decoration: BoxDecoration(
// // // // // //             color: days[i] ? Colors.deepPurple : Colors.grey.shade300,
// // // // // //             borderRadius: BorderRadius.circular(10),
// // // // // //           ),
// // // // // //
// // // // // //           child: Icon(
// // // // // //             days[i]
// // // // // //                 ? Icons.local_fire_department
// // // // // //                 : Icons.circle,
// // // // // //             color: Colors.white,
// // // // // //           ),
// // // // // //         );
// // // // // //
// // // // // //       }),
// // // // // //     );
// // // // // //   }
// // // // // //
// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //
// // // // // //     return Scaffold(
// // // // // //
// // // // // //       appBar: AppBar(
// // // // // //         title: const Text("Focus Streak"),
// // // // // //
// // // // // //         actions: [
// // // // // //
// // // // // //           /// COIN DISPLAY
// // // // // //           Padding(
// // // // // //             padding: const EdgeInsets.only(right:16),
// // // // // //
// // // // // //             child: Row(
// // // // // //               children: [
// // // // // //
// // // // // //                 const Icon(Icons.monetization_on,color: Colors.amber),
// // // // // //
// // // // // //                 const SizedBox(width:6),
// // // // // //
// // // // // //                 Text(
// // // // // //                   coins.toString(),
// // // // // //                   style: const TextStyle(
// // // // // //                       fontWeight: FontWeight.bold,
// // // // // //                       fontSize:18
// // // // // //                   ),
// // // // // //                 )
// // // // // //
// // // // // //               ],
// // // // // //             ),
// // // // // //           )
// // // // // //         ],
// // // // // //       ),
// // // // // //
// // // // // //       body: loading
// // // // // //           ? const Center(child:CircularProgressIndicator())
// // // // // //           : Padding(
// // // // // //         padding: const EdgeInsets.all(20),
// // // // // //
// // // // // //         child: Column(
// // // // // //           mainAxisAlignment: MainAxisAlignment.center,
// // // // // //
// // // // // //           children: [
// // // // // //
// // // // // //             /// STREAK COUNT
// // // // // //             Text(
// // // // // //               "🔥 $streak Day Streak",
// // // // // //               style: const TextStyle(
// // // // // //                   fontSize:32,
// // // // // //                   fontWeight:FontWeight.bold
// // // // // //               ),
// // // // // //             ),
// // // // // //
// // // // // //             const SizedBox(height:20),
// // // // // //
// // // // // //             /// STREAK VISUAL
// // // // // //             streakRow(),
// // // // // //
// // // // // //             const SizedBox(height:40),
// // // // // //
// // // // // //             /// TODAY PHONE USAGE
// // // // // //             Card(
// // // // // //               child: ListTile(
// // // // // //                 leading: const Icon(Icons.phone_android),
// // // // // //                 title: const Text("Today's Phone Usage"),
// // // // // //                 trailing: Text(
// // // // // //                   "${todayUsageHours.toStringAsFixed(1)} h",
// // // // // //                   style: const TextStyle(
// // // // // //                       fontWeight: FontWeight.bold
// // // // // //                   ),
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ),
// // // // // //
// // // // // //             const SizedBox(height:20),
// // // // // //
// // // // // //             /// LIMIT INFO
// // // // // //             const Text(
// // // // // //               "Daily limit: 10 hours\nExceeding it breaks your streak.",
// // // // // //               textAlign: TextAlign.center,
// // // // // //             ),
// // // // // //
// // // // // //             const SizedBox(height:30),
// // // // // //
// // // // // //             /// RESET BUTTON
// // // // // //             ElevatedButton.icon(
// // // // // //               onPressed: resetStreak,
// // // // // //               icon: const Icon(Icons.refresh),
// // // // // //               label: const Text("Reset Streak"),
// // // // // //             ),
// // // // // //
// // // // // //             const SizedBox(height:20),
// // // // // //
// // // // // //             const Text(
// // // // // //               "Maintain streaks to earn coins 🪙",
// // // // // //               style: TextStyle(fontSize:16),
// // // // // //             )
// // // // // //
// // // // // //           ],
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }
// // // // // import 'dart:typed_data';
// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:usage_stats/usage_stats.dart';
// // // // // import 'package:shared_preferences/shared_preferences.dart';
// // // // // import 'package:device_apps/device_apps.dart';
// // // // //
// // // // // class StreakScreen extends StatefulWidget {
// // // // //   const StreakScreen({super.key});
// // // // //
// // // // //   @override
// // // // //   State<StreakScreen> createState() => _StreakScreenState();
// // // // // }
// // // // //
// // // // // class _StreakScreenState extends State<StreakScreen> {
// // // // //
// // // // //   int streak = 0;
// // // // //   int coins = 0;
// // // // //
// // // // //   double todayUsageHours = 0;
// // // // //
// // // // //   bool loading = true;
// // // // //
// // // // //   List<UsageInfo> usageList = [];
// // // // //   Map<String, ApplicationWithIcon> installedApps = {};
// // // // //
// // // // //   List<String> coinSources = [];
// // // // //
// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();
// // // // //     initSystem();
// // // // //   }
// // // // //
// // // // //   Future<void> initSystem() async {
// // // // //
// // // // //     await loadData();
// // // // //     await loadInstalledApps();
// // // // //     await calculateTodayUsage();
// // // // //     await updateStreakLogic();
// // // // //
// // // // //     setState(() {
// // // // //       loading = false;
// // // // //     });
// // // // //   }
// // // // //
// // // // //   /// LOAD INSTALLED APPS
// // // // //   Future<void> loadInstalledApps() async {
// // // // //
// // // // //     List<Application> apps = await DeviceApps.getInstalledApplications(
// // // // //       includeAppIcons: true,
// // // // //       includeSystemApps: false,
// // // // //     );
// // // // //
// // // // //     for (var app in apps) {
// // // // //       if (app is ApplicationWithIcon) {
// // // // //         installedApps[app.packageName] = app;
// // // // //       }
// // // // //     }
// // // // //   }
// // // // //
// // // // //   /// LOAD SAVED DATA
// // // // //   Future<void> loadData() async {
// // // // //
// // // // //     final prefs = await SharedPreferences.getInstance();
// // // // //
// // // // //     streak = prefs.getInt("streak") ?? 0;
// // // // //     coins = prefs.getInt("coins") ?? 0;
// // // // //
// // // // //     coinSources =
// // // // //         prefs.getStringList("coin_sources") ?? [];
// // // // //   }
// // // // //
// // // // //   /// SAVE DATA
// // // // //   Future<void> saveData() async {
// // // // //
// // // // //     final prefs = await SharedPreferences.getInstance();
// // // // //
// // // // //     prefs.setInt("streak", streak);
// // // // //     prefs.setInt("coins", coins);
// // // // //     prefs.setStringList("coin_sources", coinSources);
// // // // //   }
// // // // //
// // // // //   /// CALCULATE PHONE USAGE
// // // // //   Future<void> calculateTodayUsage() async {
// // // // //
// // // // //     DateTime end = DateTime.now();
// // // // //     DateTime start = DateTime(end.year, end.month, end.day);
// // // // //
// // // // //     List<UsageInfo> info =
// // // // //     await UsageStats.queryUsageStats(start, end);
// // // // //
// // // // //     info.removeWhere((e) =>
// // // // //     !installedApps.containsKey(e.packageName));
// // // // //
// // // // //     usageList = info;
// // // // //
// // // // //     int totalMs = 0;
// // // // //
// // // // //     for (var app in info) {
// // // // //
// // // // //       int ms =
// // // // //           int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // // // //
// // // // //       totalMs += ms;
// // // // //     }
// // // // //
// // // // //     todayUsageHours = totalMs / 3600000;
// // // // //   }
// // // // //
// // // // //   /// UPDATE STREAK
// // // // //   Future<void> updateStreakLogic() async {
// // // // //
// // // // //     final prefs = await SharedPreferences.getInstance();
// // // // //
// // // // //     String today =
// // // // //     DateTime.now().toIso8601String().substring(0, 10);
// // // // //
// // // // //     String? lastDate = prefs.getString("last_streak_date");
// // // // //
// // // // //     if (lastDate == today) return;
// // // // //
// // // // //     if (todayUsageHours <= 20) {
// // // // //
// // // // //       streak++;
// // // // //
// // // // //       await prefs.setString("last_streak_date", today);
// // // // //
// // // // //     } else {
// // // // //
// // // // //       streak = 0;
// // // // //     }
// // // // //
// // // // //     /// COIN RULE (<10 hours usage)
// // // // //     if (todayUsageHours < 10) {
// // // // //
// // // // //       coins += 5;
// // // // //
// // // // //       coinSources.clear();
// // // // //
// // // // //       for (var app in usageList) {
// // // // //
// // // // //         int ms =
// // // // //             int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // // // //
// // // // //         double hours = ms / 3600000;
// // // // //
// // // // //         if (hours < 3) {
// // // // //
// // // // //           var name =
// // // // //               installedApps[app.packageName]?.appName ?? "";
// // // // //
// // // // //           coinSources.add(name);
// // // // //         }
// // // // //       }
// // // // //     }
// // // // //
// // // // //     saveData();
// // // // //   }
// // // // //
// // // // //   /// FORMAT TIME
// // // // //   String formatTime(String? millis) {
// // // // //
// // // // //     int ms = int.tryParse(millis ?? "0") ?? 0;
// // // // //
// // // // //     int minutes = ms ~/ 60000;
// // // // //     int hours = minutes ~/ 60;
// // // // //
// // // // //     minutes = minutes % 60;
// // // // //
// // // // //     if (hours > 0) {
// // // // //       return "${hours}h ${minutes}m";
// // // // //     }
// // // // //
// // // // //     return "${minutes}m";
// // // // //   }
// // // // //
// // // // //   /// COIN DETAIL DIALOG
// // // // //   void showCoinDetails() {
// // // // //
// // // // //     showDialog(
// // // // //       context: context,
// // // // //       builder: (_) {
// // // // //
// // // // //         return AlertDialog(
// // // // //
// // // // //           title: const Text("Coin Rewards"),
// // // // //
// // // // //           content: SizedBox(
// // // // //             width: double.maxFinite,
// // // // //
// // // // //             child: Column(
// // // // //               mainAxisSize: MainAxisSize.min,
// // // // //               children: [
// // // // //
// // // // //                 Text("Total Coins: $coins"),
// // // // //
// // // // //                 const SizedBox(height: 10),
// // // // //
// // // // //                 const Text("Earned from these apps:"),
// // // // //
// // // // //                 const SizedBox(height: 10),
// // // // //
// // // // //                 Expanded(
// // // // //                   child: ListView.builder(
// // // // //                     shrinkWrap: true,
// // // // //                     itemCount: coinSources.length,
// // // // //                     itemBuilder: (c, i) {
// // // // //
// // // // //                       return ListTile(
// // // // //                         title: Text(coinSources[i]),
// // // // //                       );
// // // // //                     },
// // // // //                   ),
// // // // //                 )
// // // // //               ],
// // // // //             ),
// // // // //           ),
// // // // //         );
// // // // //       },
// // // // //     );
// // // // //   }
// // // // //
// // // // //   /// APP CARD
// // // // //   Widget appCard(UsageInfo info) {
// // // // //
// // // // //     ApplicationWithIcon? app =
// // // // //     installedApps[info.packageName];
// // // // //
// // // // //     Uint8List? icon = app?.icon;
// // // // //
// // // // //     String name = app?.appName ?? "Unknown";
// // // // //
// // // // //     int ms =
// // // // //         int.tryParse(info.totalTimeInForeground ?? "0") ?? 0;
// // // // //
// // // // //     double hours = ms / 3600000;
// // // // //
// // // // //     bool streakSafe = hours < 3;
// // // // //
// // // // //     return Card(
// // // // //       margin:
// // // // //       const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
// // // // //
// // // // //       child: ListTile(
// // // // //
// // // // //         leading: icon != null
// // // // //             ? Image.memory(icon, width: 40)
// // // // //             : const Icon(Icons.apps),
// // // // //
// // // // //         title: Text(name),
// // // // //
// // // // //         subtitle: Text(formatTime(info.totalTimeInForeground)),
// // // // //
// // // // //         trailing: streakSafe
// // // // //             ? const Icon(Icons.local_fire_department,
// // // // //             color: Colors.orange)
// // // // //             : const Icon(Icons.warning, color: Colors.red),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //
// // // // //     return Scaffold(
// // // // //
// // // // //       appBar: AppBar(
// // // // //         title: const Text("Focus Streak"),
// // // // //
// // // // //         actions: [
// // // // //
// // // // //           /// COIN DISPLAY
// // // // //           GestureDetector(
// // // // //             onTap: showCoinDetails,
// // // // //
// // // // //             child: Padding(
// // // // //               padding: const EdgeInsets.only(right: 16),
// // // // //
// // // // //               child: Row(
// // // // //                 children: [
// // // // //
// // // // //                   const Icon(
// // // // //                     Icons.monetization_on,
// // // // //                     color: Colors.amber,
// // // // //                   ),
// // // // //
// // // // //                   const SizedBox(width: 5),
// // // // //
// // // // //                   Text(
// // // // //                     coins.toString(),
// // // // //                     style: const TextStyle(
// // // // //                         fontWeight: FontWeight.bold,
// // // // //                         fontSize: 18),
// // // // //                   )
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //           )
// // // // //         ],
// // // // //       ),
// // // // //
// // // // //       body: loading
// // // // //           ? const Center(child: CircularProgressIndicator())
// // // // //           : Column(
// // // // //
// // // // //         children: [
// // // // //
// // // // //           const SizedBox(height: 20),
// // // // //
// // // // //           Text(
// // // // //             "🔥 $streak Day Streak",
// // // // //             style: const TextStyle(
// // // // //                 fontSize: 30,
// // // // //                 fontWeight: FontWeight.bold),
// // // // //           ),
// // // // //
// // // // //           const SizedBox(height: 10),
// // // // //
// // // // //           Text(
// // // // //             "Today's Usage: ${todayUsageHours.toStringAsFixed(2)} hrs",
// // // // //           ),
// // // // //
// // // // //           const SizedBox(height: 20),
// // // // //
// // // // //           Expanded(
// // // // //             child: ListView.builder(
// // // // //               itemCount: usageList.length,
// // // // //               itemBuilder: (c, i) =>
// // // // //                   appCard(usageList[i]),
// // // // //             ),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // // import 'dart:typed_data';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:usage_stats/usage_stats.dart';
// // // // import 'package:shared_preferences/shared_preferences.dart';
// // // // import 'package:device_apps/device_apps.dart';
// // // //
// // // // class StreakScreen extends StatefulWidget {
// // // //   const StreakScreen({super.key});
// // // //
// // // //   @override
// // // //   State<StreakScreen> createState() => _StreakScreenState();
// // // // }
// // // //
// // // // class _StreakScreenState extends State<StreakScreen> {
// // // //
// // // //   int streak = 0;
// // // //   int coins = 0;
// // // //
// // // //   double todayUsageHours = 0;
// // // //
// // // //   bool loading = true;
// // // //
// // // //   List<UsageInfo> usageList = [];
// // // //   Map<String, ApplicationWithIcon> installedApps = {};
// // // //
// // // //   List<String> coinSources = [];
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     initSystem();
// // // //   }
// // // //
// // // //   /// INITIALIZE
// // // //   Future<void> initSystem() async {
// // // //
// // // //     await loadSavedData();
// // // //     await loadInstalledApps();
// // // //     await loadUsage();
// // // //     await updateStreakLogic();
// // // //
// // // //     setState(() {
// // // //       loading = false;
// // // //     });
// // // //   }
// // // //
// // // //   /// LOAD INSTALLED APPS
// // // //   Future<void> loadInstalledApps() async {
// // // //
// // // //     List<Application> apps = await DeviceApps.getInstalledApplications(
// // // //       includeAppIcons: true,
// // // //       includeSystemApps: false,
// // // //     );
// // // //
// // // //     for (var app in apps) {
// // // //       if (app is ApplicationWithIcon) {
// // // //         installedApps[app.packageName] = app;
// // // //       }
// // // //     }
// // // //   }
// // // //
// // // //   /// LOAD SAVED DATA
// // // //   Future<void> loadSavedData() async {
// // // //
// // // //     final prefs = await SharedPreferences.getInstance();
// // // //
// // // //     streak = prefs.getInt("streak") ?? 0;
// // // //     coins = prefs.getInt("coins") ?? 0;
// // // //
// // // //     coinSources = prefs.getStringList("coin_sources") ?? [];
// // // //   }
// // // //
// // // //   /// SAVE DATA
// // // //   Future<void> saveData() async {
// // // //
// // // //     final prefs = await SharedPreferences.getInstance();
// // // //
// // // //     await prefs.setInt("streak", streak);
// // // //     await prefs.setInt("coins", coins);
// // // //     await prefs.setStringList("coin_sources", coinSources);
// // // //   }
// // // //
// // // //   /// LOAD USAGE
// // // //   Future<void> loadUsage() async {
// // // //
// // // //     DateTime end = DateTime.now();
// // // //     DateTime start = DateTime(end.year, end.month, end.day);
// // // //
// // // //     List<UsageInfo> usage =
// // // //     await UsageStats.queryUsageStats(start, end);
// // // //
// // // //     usage.removeWhere(
// // // //             (e) => !installedApps.containsKey(e.packageName));
// // // //
// // // //     Map<String, UsageInfo> unique = {};
// // // //
// // // //     for (var app in usage) {
// // // //       unique[app.packageName ?? ""] = app;
// // // //     }
// // // //
// // // //     usageList = unique.values.toList();
// // // //
// // // //     int totalMs = 0;
// // // //
// // // //     for (var app in usageList) {
// // // //
// // // //       int ms =
// // // //           int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // // //
// // // //       totalMs += ms;
// // // //     }
// // // //
// // // //     todayUsageHours = totalMs / 3600000;
// // // //   }
// // // //
// // // //   /// UPDATE STREAK + COINS
// // // //   Future<void> updateStreakLogic() async {
// // // //
// // // //     final prefs = await SharedPreferences.getInstance();
// // // //
// // // //     String today =
// // // //     DateTime.now().toIso8601String().substring(0, 10);
// // // //
// // // //     String? lastDate = prefs.getString("last_streak_date");
// // // //
// // // //     if (lastDate == today) return;
// // // //
// // // //     if (todayUsageHours <= 20) {
// // // //
// // // //       streak++;
// // // //
// // // //       await prefs.setString("last_streak_date", today);
// // // //
// // // //     } else {
// // // //
// // // //       streak = 0;
// // // //     }
// // // //
// // // //     /// COIN RULE
// // // //     if (todayUsageHours < 10) {
// // // //
// // // //       coins += 5;
// // // //
// // // //       coinSources.clear();
// // // //
// // // //       for (var app in usageList) {
// // // //
// // // //         int ms =
// // // //             int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // // //
// // // //         double hours = ms / 3600000;
// // // //
// // // //         if (hours < 3) {
// // // //
// // // //           String name =
// // // //               installedApps[app.packageName]?.appName ??
// // // //                   "Unknown";
// // // //
// // // //           coinSources.add(name);
// // // //         }
// // // //       }
// // // //     }
// // // //
// // // //     saveData();
// // // //   }
// // // //
// // // //   /// FORMAT TIME
// // // //   String formatTime(String? millis) {
// // // //
// // // //     int ms = int.tryParse(millis ?? "0") ?? 0;
// // // //
// // // //     int minutes = ms ~/ 60000;
// // // //     int hours = minutes ~/ 60;
// // // //
// // // //     minutes = minutes % 60;
// // // //
// // // //     if (hours > 0) {
// // // //       return "$hours h $minutes m";
// // // //     }
// // // //
// // // //     return "$minutes m";
// // // //   }
// // // //
// // // //   /// COIN DETAIL
// // // //   void showCoinDetails() {
// // // //
// // // //     showDialog(
// // // //       context: context,
// // // //       builder: (_) {
// // // //
// // // //         return AlertDialog(
// // // //
// // // //           title: const Text("Coin Rewards"),
// // // //
// // // //           content: SizedBox(
// // // //             width: double.maxFinite,
// // // //
// // // //             child: Column(
// // // //               mainAxisSize: MainAxisSize.min,
// // // //               children: [
// // // //
// // // //                 Text("Total Coins: $coins"),
// // // //
// // // //                 const SizedBox(height: 10),
// // // //
// // // //                 const Text("Apps responsible:"),
// // // //
// // // //                 const SizedBox(height: 10),
// // // //
// // // //                 Expanded(
// // // //                   child: ListView.builder(
// // // //                     shrinkWrap: true,
// // // //                     itemCount: coinSources.length,
// // // //                     itemBuilder: (c, i) {
// // // //
// // // //                       return ListTile(
// // // //                         title: Text(coinSources[i]),
// // // //                       );
// // // //                     },
// // // //                   ),
// // // //                 )
// // // //               ],
// // // //             ),
// // // //           ),
// // // //         );
// // // //       },
// // // //     );
// // // //   }
// // // //
// // // //   /// APP CARD
// // // //   Widget appCard(UsageInfo info) {
// // // //
// // // //     ApplicationWithIcon? app =
// // // //     installedApps[info.packageName];
// // // //
// // // //     Uint8List? icon = app?.icon;
// // // //
// // // //     String name = app?.appName ?? "Unknown";
// // // //
// // // //     int ms =
// // // //         int.tryParse(info.totalTimeInForeground ?? "0") ?? 0;
// // // //
// // // //     double hours = ms / 3600000;
// // // //
// // // //     bool safe = hours < 3;
// // // //
// // // //     return Card(
// // // //       margin:
// // // //       const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// // // //
// // // //       child: ListTile(
// // // //
// // // //         leading: icon != null
// // // //             ? Image.memory(icon, width: 40, height: 40)
// // // //             : const Icon(Icons.apps),
// // // //
// // // //         title: Text(name),
// // // //
// // // //         subtitle: Text(formatTime(info.totalTimeInForeground)),
// // // //
// // // //         trailing: safe
// // // //             ? const Icon(Icons.local_fire_department,
// // // //             color: Colors.orange)
// // // //             : const Icon(Icons.warning,
// // // //             color: Colors.red),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //
// // // //     return Scaffold(
// // // //
// // // //       appBar: AppBar(
// // // //         title: const Text("Focus Streak"),
// // // //
// // // //         actions: [
// // // //
// // // //           GestureDetector(
// // // //             onTap: showCoinDetails,
// // // //
// // // //             child: Padding(
// // // //               padding: const EdgeInsets.only(right: 16),
// // // //
// // // //               child: Row(
// // // //                 children: [
// // // //
// // // //                   const Icon(Icons.monetization_on,
// // // //                       color: Colors.amber),
// // // //
// // // //                   const SizedBox(width: 6),
// // // //
// // // //                   Text(
// // // //                     coins.toString(),
// // // //                     style: const TextStyle(
// // // //                         fontWeight: FontWeight.bold,
// // // //                         fontSize: 18),
// // // //                   )
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           )
// // // //         ],
// // // //       ),
// // // //
// // // //       body: loading
// // // //           ? const Center(child: CircularProgressIndicator())
// // // //           : Column(
// // // //
// // // //         children: [
// // // //
// // // //           const SizedBox(height: 20),
// // // //
// // // //           Text(
// // // //             "🔥 $streak Day Streak",
// // // //             style: const TextStyle(
// // // //                 fontSize: 30,
// // // //                 fontWeight: FontWeight.bold),
// // // //           ),
// // // //
// // // //           const SizedBox(height: 10),
// // // //
// // // //           Text(
// // // //             "Today's Usage: ${todayUsageHours.toStringAsFixed(2)} hours",
// // // //           ),
// // // //
// // // //           const SizedBox(height: 20),
// // // //
// // // //           Expanded(
// // // //             child: ListView.builder(
// // // //               itemCount: usageList.length,
// // // //               itemBuilder: (c, i) =>
// // // //                   appCard(usageList[i]),
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // // import 'dart:typed_data';
// // // import 'package:flutter/material.dart';
// // // import 'package:usage_stats/usage_stats.dart';
// // // import 'package:shared_preferences/shared_preferences.dart';
// // // import 'package:device_apps/device_apps.dart';
// // //
// // // class StreakScreen extends StatefulWidget {
// // //   const StreakScreen({super.key});
// // //
// // //   @override
// // //   State<StreakScreen> createState() => _StreakScreenState();
// // // }
// // //
// // // class _StreakScreenState extends State<StreakScreen> {
// // //
// // //   int streak = 0;
// // //   int coins = 0;
// // //   double todayUsageHours = 0;
// // //
// // //   bool loading = true;
// // //
// // //   List<UsageInfo> usageList = [];
// // //   Map<String, ApplicationWithIcon> installedApps = {};
// // //   List<String> coinSources = [];
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     initSystem();
// // //   }
// // //
// // //   Future<void> initSystem() async {
// // //
// // //     await loadSavedData();
// // //     await loadInstalledApps();
// // //     await loadUsage();
// // //     await updateStreakLogic();
// // //
// // //     setState(() {
// // //       loading = false;
// // //     });
// // //   }
// // //
// // //   Future<void> loadInstalledApps() async {
// // //
// // //     List<Application> apps =
// // //     await DeviceApps.getInstalledApplications(
// // //       includeSystemApps: false,
// // //       includeAppIcons: true,
// // //     );
// // //
// // //     for (var app in apps) {
// // //       if (app is ApplicationWithIcon) {
// // //         installedApps[app.packageName] = app;
// // //       }
// // //     }
// // //   }
// // //
// // //   Future<void> loadSavedData() async {
// // //
// // //     final prefs = await SharedPreferences.getInstance();
// // //
// // //     streak = prefs.getInt("streak") ?? 0;
// // //     coins = prefs.getInt("coins") ?? 0;
// // //
// // //     coinSources =
// // //         prefs.getStringList("coin_sources") ?? [];
// // //   }
// // //
// // //   Future<void> saveData() async {
// // //
// // //     final prefs = await SharedPreferences.getInstance();
// // //
// // //     prefs.setInt("streak", streak);
// // //     prefs.setInt("coins", coins);
// // //     prefs.setStringList("coin_sources", coinSources);
// // //   }
// // //
// // //   Future<void> loadUsage() async {
// // //
// // //     DateTime end = DateTime.now();
// // //     DateTime start = DateTime(end.year, end.month, end.day);
// // //
// // //     List<UsageInfo> usage =
// // //     await UsageStats.queryUsageStats(start, end);
// // //
// // //     usage.removeWhere(
// // //             (e) => !installedApps.containsKey(e.packageName));
// // //
// // //     Map<String, UsageInfo> unique = {};
// // //
// // //     for (var app in usage) {
// // //       unique[app.packageName ?? ""] = app;
// // //     }
// // //
// // //     usageList = unique.values.toList();
// // //
// // //     int totalMs = 0;
// // //
// // //     for (var app in usageList) {
// // //
// // //       int ms =
// // //           int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // //
// // //       totalMs += ms;
// // //     }
// // //
// // //     todayUsageHours = totalMs / 3600000;
// // //   }
// // //
// // //   Future<void> updateStreakLogic() async {
// // //
// // //     final prefs = await SharedPreferences.getInstance();
// // //
// // //     String today =
// // //     DateTime.now().toIso8601String().substring(0, 10);
// // //
// // //     String? lastDate = prefs.getString("last_streak_date");
// // //
// // //     if (lastDate == today) return;
// // //
// // //     if (todayUsageHours <= 20) {
// // //       streak++;
// // //       prefs.setString("last_streak_date", today);
// // //     } else {
// // //       streak = 0;
// // //     }
// // //
// // //     if (todayUsageHours < 10) {
// // //
// // //       coins += 5;
// // //
// // //       coinSources.clear();
// // //
// // //       for (var app in usageList) {
// // //
// // //         int ms =
// // //             int.tryParse(app.totalTimeInForeground ?? "0") ?? 0;
// // //
// // //         double hours = ms / 3600000;
// // //
// // //         if (hours < 3) {
// // //
// // //           String name =
// // //               installedApps[app.packageName]?.appName ??
// // //                   "Unknown";
// // //
// // //           coinSources.add(name);
// // //         }
// // //       }
// // //     }
// // //
// // //     saveData();
// // //   }
// // //
// // //   String formatTime(String? millis) {
// // //
// // //     int ms = int.tryParse(millis ?? "0") ?? 0;
// // //
// // //     int minutes = ms ~/ 60000;
// // //     int hours = minutes ~/ 60;
// // //
// // //     minutes = minutes % 60;
// // //
// // //     if (hours > 0) {
// // //       return "$hours h $minutes m";
// // //     }
// // //
// // //     return "$minutes m";
// // //   }
// // //
// // //   void showCoinDetails() {
// // //
// // //     showDialog(
// // //       context: context,
// // //       builder: (_) {
// // //
// // //         return AlertDialog(
// // //
// // //           title: const Text("Coin Rewards"),
// // //
// // //           content: SizedBox(
// // //             height: 250,
// // //             width: double.maxFinite,
// // //
// // //             child: Column(
// // //
// // //               children: [
// // //
// // //                 Text("Total Coins: $coins",
// // //                     style: const TextStyle(
// // //                         fontWeight: FontWeight.bold)),
// // //
// // //                 const Divider(),
// // //
// // //                 Expanded(
// // //                   child: ListView.builder(
// // //                     itemCount: coinSources.length,
// // //                     itemBuilder: (c, i) {
// // //
// // //                       return ListTile(
// // //                         leading:
// // //                         const Icon(Icons.apps),
// // //                         title: Text(coinSources[i]),
// // //                       );
// // //                     },
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ),
// // //
// // //           actions: [
// // //             TextButton(
// // //               onPressed: () {
// // //                 Navigator.pop(context);
// // //               },
// // //               child: const Text("Close"),
// // //             )
// // //           ],
// // //         );
// // //       },
// // //     );
// // //   }
// // //
// // //   Widget buildCalendar() {
// // //
// // //     return Row(
// // //       mainAxisAlignment: MainAxisAlignment.center,
// // //       children: List.generate(7, (index) {
// // //
// // //         bool active = index < streak;
// // //
// // //         return Container(
// // //           margin: const EdgeInsets.all(4),
// // //           width: 30,
// // //           height: 30,
// // //           decoration: BoxDecoration(
// // //             color:
// // //             active ? Colors.green : Colors.grey.shade300,
// // //             borderRadius: BorderRadius.circular(6),
// // //           ),
// // //         );
// // //       }),
// // //     );
// // //   }
// // //
// // //   Widget buildAchievements() {
// // //
// // //     return Row(
// // //       mainAxisAlignment: MainAxisAlignment.center,
// // //       children: [
// // //
// // //         if (streak >= 3)
// // //           const Icon(Icons.emoji_events,
// // //               color: Colors.orange),
// // //
// // //         if (streak >= 7)
// // //           const Icon(Icons.star,
// // //               color: Colors.deepPurple),
// // //
// // //         if (streak >= 14)
// // //           const Icon(Icons.workspace_premium,
// // //               color: Colors.amber),
// // //       ],
// // //     );
// // //   }
// // //
// // //   Widget buildFocusTree() {
// // //
// // //     if (streak < 3) {
// // //       return const Icon(Icons.grass,
// // //           size: 60, color: Colors.green);
// // //     }
// // //
// // //     if (streak < 7) {
// // //       return const Icon(Icons.park,
// // //           size: 70, color: Colors.green);
// // //     }
// // //
// // //     return const Icon(Icons.forest,
// // //         size: 80, color: Colors.green);
// // //   }
// // //
// // //   Widget appCard(UsageInfo info) {
// // //
// // //     ApplicationWithIcon? app =
// // //     installedApps[info.packageName];
// // //
// // //     Uint8List? icon = app?.icon;
// // //
// // //     String name = app?.appName ?? "Unknown";
// // //
// // //     int ms =
// // //         int.tryParse(info.totalTimeInForeground ?? "0") ?? 0;
// // //
// // //     double hours = ms / 3600000;
// // //
// // //     bool safe = hours < 3;
// // //
// // //     return Card(
// // //       margin: const EdgeInsets.symmetric(
// // //           horizontal: 12, vertical: 6),
// // //
// // //       child: ListTile(
// // //
// // //         leading: icon != null
// // //             ? Image.memory(icon, width: 40)
// // //             : const Icon(Icons.apps),
// // //
// // //         title: Text(name),
// // //
// // //         subtitle: Text(formatTime(
// // //             info.totalTimeInForeground)),
// // //
// // //         trailing: safe
// // //             ? const Icon(Icons.local_fire_department,
// // //             color: Colors.orange)
// // //             : const Icon(Icons.warning,
// // //             color: Colors.red),
// // //       ),
// // //     );
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //
// // //     return Scaffold(
// // //
// // //       appBar: AppBar(
// // //         title: const Text("Focus Streak"),
// // //
// // //         actions: [
// // //
// // //           InkWell(
// // //             onTap: showCoinDetails,
// // //             child: Padding(
// // //               padding: const EdgeInsets.only(right: 16),
// // //
// // //               child: Row(
// // //                 children: [
// // //
// // //                   const Icon(Icons.monetization_on,
// // //                       color: Colors.amber),
// // //
// // //                   const SizedBox(width: 5),
// // //
// // //                   Text(
// // //                     coins.toString(),
// // //                     style: const TextStyle(
// // //                         fontWeight: FontWeight.bold,
// // //                         fontSize: 18),
// // //                   )
// // //                 ],
// // //               ),
// // //             ),
// // //           )
// // //         ],
// // //       ),
// // //
// // //       body: loading
// // //           ? const Center(
// // //           child: CircularProgressIndicator())
// // //           : Column(
// // //
// // //         children: [
// // //
// // //           const SizedBox(height: 10),
// // //
// // //           Text(
// // //             "🔥 $streak Day Streak",
// // //             style: const TextStyle(
// // //                 fontSize: 28,
// // //                 fontWeight: FontWeight.bold),
// // //           ),
// // //
// // //           const SizedBox(height: 10),
// // //
// // //           buildCalendar(),
// // //
// // //           const SizedBox(height: 10),
// // //
// // //           buildAchievements(),
// // //
// // //           const SizedBox(height: 10),
// // //
// // //           buildFocusTree(),
// // //
// // //           const SizedBox(height: 10),
// // //
// // //           Text(
// // //               "Today's Usage: ${todayUsageHours.toStringAsFixed(2)} h"),
// // //
// // //           const Divider(),
// // //
// // //           Expanded(
// // //             child: ListView.builder(
// // //               itemCount: usageList.length,
// // //               itemBuilder: (c, i) =>
// // //                   appCard(usageList[i]),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// //
// // class StreakScreen extends StatefulWidget {
// //   const StreakScreen({super.key});
// //
// //   @override
// //   State<StreakScreen> createState() => _StreakScreenState();
// // }
// //
// // class _StreakScreenState extends State<StreakScreen> {
// //
// //   int streak = 0;
// //   int dailyUsage = 0; // minutes
// //   int target = 120; // max allowed usage
// //   String lastDate = "";
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     loadData();
// //   }
// //
// //   Future loadData() async {
// //     final prefs = await SharedPreferences.getInstance();
// //
// //     streak = prefs.getInt("streak") ?? 0;
// //     lastDate = prefs.getString("lastDate") ?? "";
// //
// //     setState(() {});
// //   }
// //
// //   Future updateStreak(int todayUsage) async {
// //
// //     final prefs = await SharedPreferences.getInstance();
// //
// //     String today = DateTime.now().toString().substring(0,10);
// //
// //     if(today == lastDate) return;
// //
// //     if(todayUsage <= target){
// //       streak++;
// //     }else{
// //       streak = 0;
// //     }
// //
// //     lastDate = today;
// //
// //     prefs.setInt("streak", streak);
// //     prefs.setString("lastDate", lastDate);
// //
// //     setState(() {});
// //   }
// //
// //   @override
// //   Widget build(BuildContext context){
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Streak")),
// //       body: Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //
// //             const Text("🔥 Current Streak",style: TextStyle(fontSize:18)),
// //
// //             const SizedBox(height:10),
// //
// //             Text(
// //               "$streak Days",
// //               style: const TextStyle(fontSize:40,fontWeight:FontWeight.bold),
// //             ),
// //
// //             const SizedBox(height:20),
// //
// //             ElevatedButton(
// //               onPressed: (){
// //                 updateStreak(dailyUsage);
// //               },
// //               child: const Text("Update Today"),
// //             )
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:usage_stats/usage_stats.dart';
//
// class StreakScreen extends StatefulWidget {
//   const StreakScreen({super.key});
//
//   @override
//   State<StreakScreen> createState() => _StreakScreenState();
// }
//
// class _StreakScreenState extends State<StreakScreen> {
//
//   int streak = 0;
//   int coins = 0;
//   int todayUsageMinutes = 0;
//
//   final int targetMinutes = 300; // 🔥 5 hours = 300 min
//   String lastDate = "";
//
//   @override
//   void initState() {
//     super.initState();
//     initAll();
//   }
//
//   Future<void> initAll() async {
//     await loadData();
//     await getTodayUsage();
//     await updateStreak();
//   }
//
//   /// 📱 GET REAL USAGE
//   Future<void> getTodayUsage() async {
//
//     DateTime now = DateTime.now();
//     DateTime start =
//     DateTime(now.year, now.month, now.day, 0, 0, 0);
//
//     List<UsageInfo> stats = await UsageStats.queryUsageStats(
//       start,
//       now,
//     );
//
//     int total = 0;
//
//     for (var info in stats) {
//       if(info.totalTimeInForeground != null){
//         total += info.totalTimeInForeground! as int;
//       }
//     }
//
//     /// convert ms → minutes
//     todayUsageMinutes = total ~/ 60000;
//
//     setState(() {});
//   }
//
//   /// 💾 LOAD
//   Future<void> loadData() async {
//     final prefs = await SharedPreferences.getInstance();
//
//     streak = prefs.getInt("streak") ?? 0;
//     coins = prefs.getInt("coins") ?? 0;
//     lastDate = prefs.getString("lastDate") ?? "";
//   }
//
//   /// 🔥 MAIN LOGIC
//   Future<void> updateStreak() async {
//
//     final prefs = await SharedPreferences.getInstance();
//
//     String today = DateTime.now().toString().substring(0,10);
//
//     if(today == lastDate) return;
//
//     if(todayUsageMinutes <= targetMinutes){
//       streak++;
//       coins += 10;
//     }else{
//       streak = 0;
//     }
//
//     lastDate = today;
//
//     await prefs.setInt("streak", streak);
//     await prefs.setInt("coins", coins);
//     await prefs.setString("lastDate", lastDate);
//
//     setState(() {});
//   }
//
//   String formatUsage(int min){
//     int h = min ~/ 60;
//     int m = min % 60;
//     return "$h h $m m";
//   }
//
//   @override
//   Widget build(BuildContext context){
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Streak & Rewards"),
//         centerTitle: true,
//       ),
//
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//
//           children: [
//
//             /// 🔥 STREAK CARD
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16)),
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//
//                   children: [
//
//                     const Text("🔥 Current Streak",
//                         style: TextStyle(fontSize:16)),
//
//                     const SizedBox(height:10),
//
//                     Text(
//                       "$streak Days",
//                       style: const TextStyle(
//                           fontSize:36,
//                           fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height:20),
//
//             /// 🪙 COINS
//             Card(
//               color: Colors.orange.shade100,
//               child: ListTile(
//                 leading: const Icon(Icons.monetization_on,
//                     color: Colors.orange),
//                 title: const Text("Coins Earned"),
//                 trailing: Text(
//                   "$coins",
//                   style: const TextStyle(
//                       fontSize:20,
//                       fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height:20),
//
//             /// 📊 USAGE
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.access_time),
//                 title: const Text("Today's Usage"),
//                 subtitle: Text(formatUsage(todayUsageMinutes)),
//               ),
//             ),
//
//             const SizedBox(height:20),
//
//             /// 🎯 TARGET
//             Card(
//               child: ListTile(
//                 leading: const Icon(Icons.flag),
//                 title: const Text("Target"),
//                 subtitle: Text("5 hours max"),
//               ),
//             ),
//
//             const SizedBox(height:30),
//
//             /// 🔄 REFRESH BUTTON
//             ElevatedButton.icon(
//               onPressed: () async {
//                 await getTodayUsage();
//                 await updateStreak();
//               },
//               icon: const Icon(Icons.refresh),
//               label: const Text("Refresh"),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usage_stats/usage_stats.dart';

class StreakScreen extends StatefulWidget {
  const StreakScreen({super.key});

  @override
  State<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends State<StreakScreen> {

  int streak = 0;
  int coins = 0;
  int usageMinutes = 0;

  final int targetMinutes = 300; // 5 hours
  String lastUpdatedDate = "";

  bool loading = true;
  bool permissionGranted = false;

  @override
  void initState() {
    super.initState();
    init();
  }

  /// 🔥 INIT
  Future<void> init() async {
    await checkPermission();
    await loadData();

    if(permissionGranted){
      await calculateUsage();
      await updateStreakIfNeeded();
    }

    setState(() {
      loading = false;
    });
  }

  /// 🔐 PERMISSION CHECK
  Future<void> checkPermission() async {
    try {
      final now = DateTime.now();
      final start = now.subtract(const Duration(minutes: 1));

      final data = await UsageStats.queryUsageStats(start, now);

      permissionGranted = data.isNotEmpty;
    } catch (_) {
      permissionGranted = false;
    }
  }

  Future<void> openPermission() async {
    await UsageStats.grantUsagePermission();
  }

  /// 📊 GET USAGE
  Future<void> calculateUsage() async {

    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);

    final stats = await UsageStats.queryUsageStats(start, now);

    int total = 0;

    for (var app in stats) {
      final time = app.totalTimeInForeground;
      if (time != null) total += time as int;
    }

    usageMinutes = total ~/ 60000;
  }

  /// 💾 LOAD DATA
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    streak = prefs.getInt("streak") ?? 0;
    coins = prefs.getInt("coins") ?? 0;
    lastUpdatedDate = prefs.getString("date") ?? "";
  }

  /// 🔥 STREAK LOGIC
  Future<void> updateStreakIfNeeded() async {

    final prefs = await SharedPreferences.getInstance();

    final today = DateTime.now().toString().substring(0,10);

    if(today == lastUpdatedDate) return;

    if(usageMinutes <= targetMinutes){
      streak++;
      coins += 10;
    } else {
      streak = 0;
    }

    lastUpdatedDate = today;

    await prefs.setInt("streak", streak);
    await prefs.setInt("coins", coins);
    await prefs.setString("date", lastUpdatedDate);
  }

  String formatTime(int min){
    int h = min ~/ 60;
    int m = min % 60;
    return "$h h $m m";
  }

  double progress(){
    return (usageMinutes / targetMinutes).clamp(0, 1);
  }

  /// 🔄 REFRESH
  Future<void> refresh() async {
    await calculateUsage();
    await updateStreakIfNeeded();
    setState(() {});
  }

  @override
  Widget build(BuildContext context){

    if(loading){
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    /// ❌ PERMISSION SCREEN
    if(!permissionGranted){
      return Scaffold(
        appBar: AppBar(title: const Text("Streak")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(Icons.lock_outline,size:80),

              const SizedBox(height:20),

              const Text("Usage Permission Required"),

              const SizedBox(height:10),

              ElevatedButton(
                onPressed: openPermission,
                child: const Text("Grant Permission"),
              )
            ],
          ),
        ),
      );
    }

    /// ✅ MAIN UI
    return Scaffold(
      appBar: AppBar(
        title: const Text("🔥 Streak & Rewards"),
        centerTitle: true,
      ),

      body: RefreshIndicator(
        onRefresh: refresh,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            /// 🔥 STREAK CARD
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [

                    const Text("Current Streak"),

                    const SizedBox(height:10),

                    Text(
                      "$streak Days",
                      style: const TextStyle(
                          fontSize:40,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height:20),

            /// 🪙 COINS
            Card(
              color: Colors.orange.shade100,
              child: ListTile(
                leading: const Icon(Icons.monetization_on,color: Colors.orange),
                title: const Text("Coins"),
                trailing: Text(
                  "$coins",
                  style: const TextStyle(fontSize:20),
                ),
              ),
            ),

            const SizedBox(height:20),

            /// 📊 USAGE
            Card(
              child: ListTile(
                leading: const Icon(Icons.access_time),
                title: const Text("Today's Usage"),
                subtitle: Text(formatTime(usageMinutes)),
              ),
            ),

            const SizedBox(height:10),

            /// 🎯 PROGRESS
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text("Daily Limit Progress"),

                const SizedBox(height:6),

                LinearProgressIndicator(
                  value: progress(),
                  minHeight: 8,
                ),
              ],
            ),

            const SizedBox(height:20),

            /// STATUS
            Card(
              child: ListTile(
                leading: Icon(
                  usageMinutes <= targetMinutes
                      ? Icons.check_circle
                      : Icons.cancel,
                  color: usageMinutes <= targetMinutes
                      ? Colors.green
                      : Colors.red,
                ),
                title: Text(
                  usageMinutes <= targetMinutes
                      ? "You are on track 🎯"
                      : "Limit exceeded ⚠️",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}