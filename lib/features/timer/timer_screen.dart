import 'package:flutter/material.dart';
import 'dart:async';

import '../../shared/services/storage_service.dart';
class TimerScreen extends StatefulWidget {
  final int duration;
  const TimerScreen({super.key, required this.duration});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  late int remaining;
  Timer? timer;
  bool isRunning=false;
  @override
  void initState(){
    super.initState();
    remaining=widget.duration;
  }
  void startOrResumeTimer(){
    if(isRunning) return;
    setState(() {
      isRunning=true;
    });
    timer=Timer.periodic(const Duration(seconds: 1),(_){
      if(remaining>0){
        setState(() {
          remaining--;
        });
      }else{
        timer?.cancel();
        setState(() {
          isRunning=false;
        });
      }
    });
  }
  void pauseTimer(){
    timer?.cancel();
    setState(() {
      isRunning=false;
    });
  }
  void resetTimer(){
    timer?.cancel();
    setState(() {
      remaining=widget.duration;
      isRunning=false;
    });
  }
  String formatTime(int seconds){
    final m=seconds ~/60;
    final s= seconds%60;
    return "${m.toString().padLeft(2,'0')}:${s.toString().padLeft(2,'0')}";
  }
  @override
  void dispose(){
    timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    double progress= remaining/widget.duration;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        title: const Text("Practice Timer"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(height: 220,
                width: 220,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 10,
                    backgroundColor: Colors.grey.shade400,
                    valueColor: const AlwaysStoppedAnimation(Color(0xFF4CAF50)),
                  ),
                ),
                Column(
                  children: [
                    Text(
                      formatTime(remaining),
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "Keep Breathing 🧘",
                      style: TextStyle(color: Colors.grey),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(height: 40,),
            Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  )
              ,onPressed: isRunning ? pauseTimer : startOrResumeTimer,
                  child: Text(
                    isRunning
                        ? "Pause"
                        : (remaining == widget.duration
                        ? "Start"
                        : "Resume"),
                    style: const TextStyle(fontSize: 16),
                  ),
              ),
              const SizedBox(width: 15,),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: resetTimer,
                child: const Text("Reset"),
              ),
            ],
            ),
        const SizedBox(height: 15,),
            ElevatedButton(onPressed: () async {
            await StreakService.markTodayDone();
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Marked as completed ✅")),);
            }, child: Text("Marks as done"))
          ],

        ),

      ),
    );
  }
}
