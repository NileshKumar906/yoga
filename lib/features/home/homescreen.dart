import 'package:flutter/material.dart';
import 'package:yoga/features/dashboard.dart';
import 'package:yoga/features/profile_page.dart';
import '../../shared/services/storage_service.dart';
import '../yoga/yoga_list_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int streak = 0;
  List<String> completedDates = [];
  String getGreeting() {
    final hour = DateTime.now().hour;
    const String name = "Nilesh";

    if (hour >= 5 && hour < 12) {
      return "Good Morning, $name";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon, $name";
    } else if (hour >= 17 && hour < 21) {
      return "Good Evening, $name";
    } else {
      return "Good Night, $name";
    }
  }
  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    streak = await StreakService.getStreak();
    completedDates = await StreakService.getCompletedDates();
    setState(() {});
  }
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
      appBar: AppBar(
        toolbarHeight: 70,
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Yoga se Hoga 🧘",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              getGreeting(),
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ],
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProfilePage()),
                );
              },
              icon: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey.shade200,
                child: const Icon(Icons.person, color: Colors.black87),
              ),
            ),
          ),
        ],
      ),

      /// ✅ FIX: BODY ADDED
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔥 PROGRESS CARD
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// 🔹 HEADER
                    Row(
                      children: [
                        const Text(
                          "Your Progress",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),

                        GestureDetector(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => Dashboard()),
                            );

                            /// 🔥 REFRESH AFTER RETURN
                            loadData();
                          },
                          child: const Text(
                            "View Stats",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    /// 🔥 STREAK (DYNAMIC)
                    Row(
                      children: [
                        const Text("🔥", style: TextStyle(fontSize: 18)),
                        const SizedBox(width: 6),
                        Text(
                          "$streak Day Streak",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      "Keep going! You're doing great.",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// 📅 WEEK VIEW (REAL DATA)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: getWeekStatus().map((day) {
                        return Column(
                          children: [

                            /// 🔵 TODAY HIGHLIGHT
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: day["isToday"]
                                    ? Border.all(color: Colors.blue, width: 2)
                                    : null,
                              ),

                              child: Container(
                                height: 36,
                                width: 36,
                                decoration: BoxDecoration(
                                  color: day["done"]
                                      ? Colors.green.withOpacity(0.2)
                                      : Colors.grey.shade200,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  day["done"]
                                      ? Icons.check
                                      : Icons.close,
                                  size: 18,
                                  color: day["done"]
                                      ? Colors.green
                                      : Colors.redAccent,
                                ),
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              day["day"],
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: day["isToday"]
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            /// 🖼 HERO CARD
            Container(
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [

                    Positioned.fill(
                      child: Image.asset(
                        "assets/images/img.png",
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.65),
                              Colors.transparent,
                            ],
                            begin: Alignment.bottomLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                      ),
                    ),

                    const Positioned(
                      left: 20,
                      right: 20,
                      bottom: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Breathe.\nStretch.\nFeel Better.",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              height: 1.3,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Start your journey,\n to a healthier you \none pose at a time.",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// 📌 PRACTICE HEADER
            Row(
              children: [
                const Text(
                  "Practice Today",
                  style:
                  TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => YogaListScreen()),
                    );
                  },
                  child: const Text(
                    "See All >",
                    style:
                    TextStyle(color: Colors.green, fontSize: 16),
                  ),
                )
              ],
            ),

            const SizedBox(height: 8),

            /// 🖼 IMAGES
            Row(
              children: [
                Expanded(child: imageBox("assets/images/1.png")),
                const SizedBox(width: 6),
                Expanded(child: imageBox("assets/images/2.png")),
                const SizedBox(width: 6),
                Expanded(child: imageBox("assets/images/3.png")),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget imageBox(String path) {
    return SizedBox(
      height: 200,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.asset(path, fit: BoxFit.cover),
      ),
    );
  }

  Widget dayItem(IconData icon, Color color, String day) {
    return Column(
      children: [
        Container(
          height: 36,
          width: 36,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(height: 6),
        Text(day, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}