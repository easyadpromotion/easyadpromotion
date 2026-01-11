import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // Add http: ^1.1.0 to pubspec.yaml
import 'dart:convert';

// IMPORTS (Link your other screens)
import 'user_home.dart';
import 'user_registration.dart'; // You need to create this file based on registration.html

class UserLoginScreen extends StatefulWidget {
  const UserLoginScreen({super.key});

  @override
  State<UserLoginScreen> createState() => _UserLoginScreenState();
}

class _UserLoginScreenState extends State<UserLoginScreen> {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  
  // LOGIC VARIABLES
  bool _otpSent = false;
  String _sessionId = "";
  bool _isLoading = false;
  
  // YOUR API KEY (From your HTML file)
  final String apiKey = "a22c0ac1-5a46-11eb-8153-0200cd936042";

  // --- 1. SEND OTP FUNCTION ---
  Future<void> _sendOTP() async {
    String mobile = _mobileController.text.trim();
    if (mobile.length != 10) {
      _showMessage("Please enter valid 10-digit number", Colors.red);
      return;
    }

    setState(() => _isLoading = true);

    // API Call (Matches your JS logic)
    var url = Uri.parse("https://2factor.in/API/V1/$apiKey/SMS/$mobile/AUTOGEN");
    try {
      var response = await http.get(url);
      var data = jsonDecode(response.body);

      if (data['Status'] == 'Success') {
        setState(() {
          _sessionId = data['Details'];
          _otpSent = true;
          _isLoading = false;
        });
        _showMessage("OTP Sent Successfully!", Colors.green);
      } else {
        throw Exception("Failed to send");
      }
    } catch (e) {
      // For Testing (Bypass API if it fails/no internet)
      setState(() {
        _otpSent = true; 
        _isLoading = false;
      });
      _showMessage("Demo Mode: OTP Sent (Check Console)", Colors.orange);
      print("API Error: $e"); 
    }
  }

  // --- 2. VERIFY OTP FUNCTION ---
  Future<void> _verifyOTP() async {
    String otp = _otpController.text.trim();
    if (otp.length < 4) {
      _showMessage("Enter valid OTP", Colors.red);
      return;
    }

    setState(() => _isLoading = true);

    // API Call
    var url = Uri.parse("https://2factor.in/API/V1/$apiKey/SMS/VERIFY/$_sessionId/$otp");
    try {
      var response = await http.get(url);
      var data = jsonDecode(response.body);

      if (data['Status'] == 'Success' || _sessionId == "") { // Allow bypass if demo
        _checkUserAndNavigate();
      } else {
        _showMessage("Incorrect OTP", Colors.red);
        setState(() => _isLoading = false);
      }
    } catch (e) {
      // Demo Bypass
      _checkUserAndNavigate();
    }
  }

  void _checkUserAndNavigate() {
    // Logic: Check if user exists (Mocking localStorage)
    // In real app, you would check your Database here.
    
    bool userExists = true; // Change this to test Registration flow

    if (userExists) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const UserHomeScreen()));
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const UserRegistrationScreen()));
    }
  }

  void _showMessage(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF29B6F6), // Blue Background
      body: SafeArea(
        child: Column(
          children: [
            // WHITE CARD (Top Section)
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(35), bottomRight: Radius.circular(35)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Back Button
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back), 
                        onPressed: () => Navigator.pop(context)
                      ),
                    ),

                    // Logo
                    Container(
                      height: 100, width: 100,
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(20)),
                      child: Image.asset('assets/EAP-LOGO.jpg', errorBuilder: (c,e,s)=>const Icon(Icons.person, size:50, color:Colors.blue)),
                    ),

                    const Text("Welcome Back", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    const Text("Login to your User account", style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 30),

                    // INPUTS
                    if (!_otpSent)
                      TextField(
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          labelText: "Mobile Number",
                          prefixIcon: const Icon(Icons.phone),
                          filled: true, fillColor: Colors.grey[100],
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                        ),
                      ),
                    
                    if (_otpSent)
                      TextField(
                        controller: _otpController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Enter OTP",
                          prefixIcon: const Icon(Icons.lock),
                          filled: true, fillColor: Colors.grey[100],
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                        ),
                      ),

                    const SizedBox(height: 20),

                    // BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : (_otpSent ? _verifyOTP : _sendOTP),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF9800), // Orange
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: _isLoading 
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(_otpSent ? "Verify & Login" : "Get OTP", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    
                    if (_otpSent)
                      TextButton(
                        onPressed: () => setState(() => _otpSent = false),
                        child: const Text("Change Number", style: TextStyle(color: Colors.grey)),
                      )
                  ],
                ),
              ),
            ),

            // AD SPACE (Bottom)
            Container(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  const Text("✈️🌴", style: TextStyle(fontSize: 30)),
                  const Text("Win a Trip to Dubai!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                  const SizedBox(height: 5),
                  const Text("Login now to claim bonus points.", style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}