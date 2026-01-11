import 'package:flutter/material.dart';
import 'dart:async';

class UserViewVideoScreen extends StatefulWidget {
  const UserViewVideoScreen({super.key});

  @override
  State<UserViewVideoScreen> createState() => _UserViewVideoScreenState();
}

class _UserViewVideoScreenState extends State<UserViewVideoScreen> {
  double progress = 0.0;
  bool isCompleted = false;

  @override
  void initState() {
    super.initState();
    _simulateVideoPlay();
  }

  void _simulateVideoPlay() {
    // Simulates a 5-second video
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      setState(() {
        progress += 0.01;
        if (progress >= 1.0) {
          progress = 1.0;
          isCompleted = true;
          timer.cancel();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Video Placeholder
            Center(
              child: Container(
                width: double.infinity,
                height: 300,
                color: Colors.grey[900],
                child: const Center(
                  child: Icon(Icons.play_circle_fill, color: Colors.white, size: 60),
                ),
              ),
            ),

            // Progress Bar (Top)
            Positioned(
              top: 0, left: 0, right: 0,
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey[800],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
                minHeight: 4,
              ),
            ),

            // Close Button
            Positioned(
              top: 15, right: 15,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, color: Colors.white, size: 30),
              ),
            ),

            // Claim Button (Appears at bottom when done)
            if (isCompleted)
              Positioned(
                bottom: 30, left: 20,