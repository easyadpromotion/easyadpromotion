import 'package:flutter/material.dart';
import 'dart:async';

class UserViewFrameScreen extends StatefulWidget {
  const UserViewFrameScreen({super.key});

  @override
  State<UserViewFrameScreen> createState() => _UserViewFrameScreenState();
}

class _UserViewFrameScreenState extends State<UserViewFrameScreen> {
  int timeLeft = 5; // 5 Seconds Timer
  bool isClaimable = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() => timeLeft--);
      } else {
        _timer?.cancel();
        setState(() => isClaimable = true);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              color: Colors.black,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Ad • 5 Seconds", style: TextStyle(color: Colors.white70, fontSize: 12)),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close, color: Colors.white),
                  )
                ],
              ),
            ),

            // Ad Image Area (Expanded)
            Expanded(
              child: Container(
                color: Colors.black87,
                child: Center(
                  child: Image.network(
                    "https://via.placeholder.com/400x600?text=ADVERTISEMENT",
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Text("Ad Image Loading...", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ),
            ),

            // Bottom Action Bar
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -5))],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isClaimable ? () {
                    Navigator.pop(context); // Close Ad
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Reward Added: ₹5.00!"), backgroundColor: Colors.green),
                    );
                  } : null, // Disable if timer running
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isClaimable ? const Color(0xFF00C853) : Colors.grey.shade300,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    isClaimable ? "CLAIM REWARD ₹5.00" : "Wait ${timeLeft}s...",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isClaimable ? Colors.white : Colors.grey),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}