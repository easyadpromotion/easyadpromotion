import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5), // Light Grey Body
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. DARK HEADER
            Container(
              padding: const EdgeInsets.fromLTRB(25, 60, 25, 50), // Extra bottom padding for overlap
              decoration: const BoxDecoration(
                color: Color(0xFF2D3436),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Master Control 🛡️",
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("Log Out", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),

            // 2. OVERLAPPING STATS GRID
            Transform.translate(
              offset: const Offset(0, -30), // Move up by 30px
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.5,
                  children: [
                    _buildStatCard("Revenue", "₹ 45.2k", Colors.black87),
                    _buildStatCard("Users", "1,250", Colors.black87),
                    _buildStatCard("Live Ads", "85", Colors.black87),
                    _buildStatCard("Pending", "7", const Color(0xFFD63031)), // Red Text
                  ],
                ),
              ),
            ),

            // 3. MANAGEMENT TOOLS LIST
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Text(
                "Management Tools",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black54),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildActionCard(
                    icon: Icons.hourglass_top,
                    iconColor: Colors.orange,
                    bgIcon: Colors.orange.shade50,
                    title: "Ad Approvals",
                    subtitle: "Verify & Publish campaigns",
                    badgeCount: 5,
                  ),
                  _buildActionCard(
                    icon: Icons.payments,
                    iconColor: Colors.blue,
                    bgIcon: Colors.blue.shade50,
                    title: "Withdrawals",
                    subtitle: "Approve bank transfers",
                    badgeCount: 2,
                  ),
                  _buildActionCard(
                    icon: Icons.people,
                    iconColor: Colors.green,
                    bgIcon: Colors.green.shade50,
                    title: "User Management",
                    subtitle: "View & Block users",
                  ),
                  _buildActionCard(
                    icon: Icons.settings,
                    iconColor: Colors.purple,
                    bgIcon: Colors.purple.shade50,
                    title: "App Settings",
                    subtitle: "Set rates & commissions",
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color textColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 5),
          Text(label.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon, required Color iconColor, required Color bgIcon,
    required String title, required String subtitle, int badgeCount = 0
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)],
      ),
      child: Row(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(color: bgIcon, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    if (badgeCount > 0)
                      Container(
                        margin: const EdgeInsets.only(left: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD63031),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(badgeCount.toString(), style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      )
                  ],
                ),
                const SizedBox(height: 2),
                Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    );
  }
}