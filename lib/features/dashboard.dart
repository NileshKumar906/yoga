import 'package:flutter/material.dart';
import '../shared/services/storage_service.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int streak = 0;
  int longestStreak = 0;
  int totalDays = 0;
  List<String> completedDates = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// 🔥 LOAD ALL DATA
  void loadData() async {
    completedDates = await StreakService.getCompletedDates();
    streak = await StreakService.getStreak();

    totalDays = completedDates.length;
    longestStreak = calculateLongestStreak();

    setState(() {});
  }

  /// 🏆 LONGEST STREAK
  int calculateLongestStreak() {
    if (completedDates.isEmpty) return 0;

    List<DateTime> dates =
    completedDates.map((e) => DateTime.parse(e)).toList();

    dates.sort();

    int maxStreak = 1;
    int current = 1;

    for (int i = 1; i < dates.length; i++) {
      if (dates[i].difference(dates[i - 1]).inDays == 1) {
        current++;
        maxStreak = current > maxStreak ? current : maxStreak;
      } else {
        current = 1;
      }
    }

    return maxStreak;
  }

  /// 📅 WEEK VIEW
  List<Map<String, dynamic>> getWeekStatus() {
    final today = DateTime.now();

    return List.generate(7, (index) {
      final date = today.subtract(Duration(days: 6 - index));
      final formatted = date.toIso8601String().split('T')[0];

      return {
        "day": ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"]
        [date.weekday - 1],
        "done": completedDates.contains(formatted),
        "isToday": date.day == today.day,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F6),

      appBar: AppBar(
        title: const Text("Your Dashboard"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔥 STREAK CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Text("🔥", style: TextStyle(fontSize: 30)),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$streak Day Streak",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text("Keep it going! 💪"),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 📊 STATS
            Row(
              children: [
                statBox("Total Days", totalDays.toString(), Colors.blue),
                const SizedBox(width: 10),
                statBox("Best Streak", longestStreak.toString(), Colors.orange),
              ],
            ),

            const SizedBox(height: 20),

            /// 📅 WEEK VIEW
            const Text(
              "This Week",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: getWeekStatus().map((day) {
                return Column(
                  children: [
                    if(day["isToday"]==true)
                      const Text(
                        "Today",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),

                    const SizedBox(height: 4,),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: day["done"]
                            ? Colors.green.withOpacity(0.2)
                            : Colors.grey.shade200,
                        shape: BoxShape.circle,
                        border: day["isToday"]
                            ? Border.all(color: Colors.green, width: 2)
                            : null,
                      ),
                      child: Icon(
                        day["done"] ? Icons.check : Icons.close,
                        color: day["done"]
                            ? Colors.green
                            : Colors.redAccent,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(day["day"]),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  /// 📦 STAT BOX
  Widget statBox(String title, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }
}