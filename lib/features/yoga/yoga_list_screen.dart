import 'package:flutter/material.dart';
import 'package:yoga/features/yoga/yoga_detail_screen.dart';
import '../../shared/models/yoga_model.dart';

class YogaListScreen extends StatelessWidget {
  const YogaListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<YogaModel> yogaList = [


      YogaModel(
        name: "Tadasana (Mountain Pose)",
        category: "Beginner",
        duration: 60,
        description: "A foundational standing pose that improves posture, balance, and body awareness.",
        benefits: "Improves posture, strengthens thighs and knees, enhances balance, increases awareness.",
        precautions: "Avoid if you have severe low blood pressure or dizziness.",
        steps: [
          "Stand straight with feet together",
          "Distribute weight evenly on both feet",
          "Lift arms overhead with palms facing each other",
          "Stretch your whole body upward",
          "Hold position and breathe normally",
        ],
        image: "assets/images/1.png",
        videoLink: 'https://youtu.be/t4EFxQDhA8A?si=Nm4oLcOwWfjDM03R',
      ),

      YogaModel(
        name: "Vrikshasana (Tree Pose)",
        category: "Beginner",
        duration: 45,
        description: "A balancing pose that strengthens the legs and improves focus.",
        benefits: "Improves balance, strengthens legs, enhances concentration.",
        precautions: "Avoid if you have knee injuries or difficulty balancing.",
        steps: [
          "Stand straight and shift weight to one leg",
          "Place the other foot on inner thigh",
          "Join palms above head",
          "Keep gaze fixed at one point",
          "Hold and breathe steadily",
        ],
        image: "assets/images/2.png", videoLink: '',
      ),

      YogaModel(
        name: "Bhujangasana (Cobra Pose)",
        category: "Beginner",
        duration: 30,
        description: "A gentle backbend that stretches the spine and opens the chest.",
        benefits: "Strengthens spine, opens chest, improves flexibility, relieves stress.",
        precautions: "Avoid if you have back injuries or are pregnant.",
        steps: [
          "Lie on your stomach",
          "Place palms under shoulders",
          "Inhale and lift chest upward",
          "Keep elbows slightly bent",
          "Hold and breathe normally",
        ],
        image: "assets/images/3.png", videoLink: '',
      ),


    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Yoga"),
        centerTitle: true,
        backgroundColor: Colors.white70,
        elevation: 0,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: yogaList.length,
        itemBuilder: (context, index) {
          final yoga = yogaList[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => YogaDetailScreen(yoga: yoga),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              height: 650,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                   color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ],
              ),

              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  children: [

                    /// 🔹 IMAGE
                    Positioned.fill(
                      child: Image.asset(
                        yoga.image,
                        fit: BoxFit.cover,
                      ),
                    ),

                    /// 🔹 DARK GRADIENT OVERLAY
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.7),
                              Colors.transparent,
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                    ),

                    /// 🔹 TEXT CONTENT
                    Positioned(
                      bottom: 16,
                      left: 16,
                      right: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            yoga.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            yoga.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// 🔹 CATEGORY BADGE
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(yoga.category),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          yoga.category,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),

                    /// 🔹 DURATION BADGE
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "${yoga.duration}s",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// 🎨 Category Color Helper
  Color _getCategoryColor(String category) {
    switch (category) {
      case "Beginner":
        return Colors.green;
      case "Intermediate":
        return Colors.orange;
      case "Advanced":
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
}