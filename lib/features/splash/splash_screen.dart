import 'package:flutter/material.dart';

import '../home/homescreen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Future.delayed(const Duration(seconds: 1),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> const HomeScreen()));
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child: Text("Yoga se Hoga", style: TextStyle(fontSize: 28),),
      )
    );
  }
}
