import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// IMPORTS - Make sure you created these files!
import 'user_login.dart';
import 'vendor_login.dart';
import 'admin_login.dart';

void main() {
  runApp(const EapApp());
}

class EapApp extends StatelessWidget {
  const EapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EAP App',
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        primaryColor: const Color(0xFF29B6F6),
        useMaterial3: true,
      ),
      home: const RoleSelectionScreen(),
    );
  }
}

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0), // Grey Desktop BG
      body: Center(
        child: Container(
          width: 360,
          height: 800,
          decoration: BoxDecoration(
            color: const Color(0xFF29B6F6), // Blue Phone BG
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: Colors.black, width: 10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
                ),
                child: Column(
                  children: [
                    Image.asset('assets/EAP-LOGO.jpg', width: 80, errorBuilder: (c,e,s)=>const Icon(Icons.star, size:60, color:Colors.blue)),
                    const SizedBox(height: 10),
                    const Text("EASY AD PROMOTION", style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF01579B))),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
              const Text("Welcome to EAP", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              const Text("Choose your role:", style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 30),

              // ROLE BUTTONS
              _roleBtn(context, "I am a User", "View Ads & Earn", Icons.person, Colors.redAccent, const UserLoginScreen()),
              _roleBtn(context, "I am a Vendor", "Post Ads & Grow", Icons.store, Colors.teal, const VendorLoginScreen()),
              
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c)=> const AdminLoginScreen())),
                child: const Text("Admin Access", style: TextStyle(color: Colors.white54, fontSize: 12)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleBtn(BuildContext context, String title, String sub, IconData icon, Color color, Widget page) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => page)),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8, offset: const Offset(0, 4))],
          border: Border.all(color: Colors.white30),
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text(sub, style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
            const Spacer(),
            Icon(icon, color: Colors.white, size: 30),
          ],
        ),
      ),
    );
  }
}