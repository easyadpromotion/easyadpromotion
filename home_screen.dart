import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // Tracks the active bottom tab

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Light Grey Body Background
      
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. THE ORANGE HEADER SECTION
            _buildHeader(),

            const SizedBox(height: 20),

            // 2. QUICK MENU (Frame, Video, Survey)
            _buildQuickMenu(),

            const SizedBox(height: 20),

            // 3. SPONSORED TASKS TITLE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  const Text(
                    "Sponsored Tasks",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const Spacer(),
                  Text("See All", style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 4. TASK LIST
            _buildTaskCard(
              icon: Icons.image,
              color: Colors.purple.shade100,
              iconColor: Colors.purple,
              title: "Watch Frame Ads",
              subtitle: "Earn ₹5.00 per ad",
            ),
            _buildTaskCard(
              icon: Icons.play_circle_fill,
              color: Colors.red.shade100,
              iconColor: Colors.red,
              title: "Watch Video Ads",
              subtitle: "Earn ₹10.00 per video",
            ),
             _buildTaskCard(
              icon: Icons.assignment,
              color: Colors.blue.shade100,
              iconColor: Colors.blue,
              title: "Complete Survey",
              subtitle: "Earn ₹50.00 per survey",
            ),
            
            const SizedBox(height: 100), // Space for bottom nav
          ],
        ),
      ),

      // 5. BOTTOM NAVIGATION BAR
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: GNav( // Custom Navigation Row
              tabs: const [
                _NavBtn(icon: Icons.home_rounded, label: "Home", isActive: true),
                _NavBtn(icon: Icons.campaign_rounded, label: "Ads", isActive: false),
                _NavBtn(icon: Icons.account_balance_wallet_rounded, label: "Wallet", isActive: false),
                _NavBtn(icon: Icons.settings_rounded, label: "Settings", isActive: false),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- WIDGET BUILDER FUNCTIONS ---

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(25, 60, 25, 30),
      decoration: const BoxDecoration(
        color: Color(0xFFFF9800), // THE EAP ORANGE
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
        boxShadow: [BoxShadow(color: Colors.orangeAccent, blurRadius: 20, offset: Offset(0, 10))],
      ),
      child: Column(
        children: [
          // Top Row: Profile - Logo - Bell
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _glassIcon(Icons.person), // Profile
              
              // Central Logo Box
              Container(
                width: 60, height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
                ),
                // Use your logo image here
                child: const Icon(Icons.change_history, color: Color(0xFF0277BD), size: 35),
              ),

              _glassIcon(Icons.notifications), // Bell
            ],
          ),

          const SizedBox(height: 30),

          // Stats Cards Row
          Row(
            children: [
              _buildStatCard("LOCATION", "India", Icons.location_on, Colors.redAccent),
              const SizedBox(width: 15),
              _buildStatCard("BALANCE", "₹ 0.70", Icons.monetization_on, Colors.amber),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2), // Glass Effect
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
                Icon(icon, color: iconColor, size: 18),
              ],
            ),
            const SizedBox(height: 5),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _menuItem("Frame Ads", Icons.wallpaper, Colors.blue),
          _menuItem("Video Ads", Icons.play_arrow, Colors.red),
          _menuItem("Surveys", Icons.assignment, Colors.purple),
        ],
      ),
    );
  }

  Widget _menuItem(String title, IconData icon, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildTaskCard({required IconData icon, required Color color, required Color iconColor, required String title, required String subtitle}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(15)),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(color: const Color(0xFFFF9800), borderRadius: BorderRadius.circular(20)),
            child: const Text("Start", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _glassIcon(IconData icon) {
    return Container(
      width: 45, height: 45,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}

// Simple Custom Navigation Button Class
class _NavBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  const _NavBtn({required this.icon, required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? const Color(0xFFFF9800) : Colors.grey[400], size: 28),
        Text(label, style: TextStyle(fontSize: 10, color: isActive ? const Color(0xFFFF9800) : Colors.grey[400], fontWeight: FontWeight.bold)),
      ],
    );
  }
}

// Placeholder for Row container (simplified for this snippet)
class GNav extends StatelessWidget {
  final List<Widget> tabs;
  const GNav({super.key, required this.tabs});
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: tabs);
  }
}