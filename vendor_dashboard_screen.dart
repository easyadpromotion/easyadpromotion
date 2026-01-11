import 'package:flutter/material.dart';
import 'vendor_create_campaign.dart'; // We will create this next
import 'vendor_manage_ads.dart';      // And this

class VendorDashboardScreen extends StatelessWidget {
  const VendorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1), // Light Teal BG
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. TEAL HEADER
            Container(
              padding: const EdgeInsets.fromLTRB(25, 60, 25, 40),
              decoration: const BoxDecoration(
                color: Color(0xFF009688), // Vendor Teal
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Color(0xFF009688)),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Welcome back,", style: TextStyle(color: Colors.white70, fontSize: 12)),
                      Text("CMR Shopping Mall", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Spacer(),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.notifications, color: Colors.white)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 2. MAIN ACTION BUTTONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildVendorCard(
                    context,
                    title: "Create Campaign",
                    subtitle: "Post Frame, Video or Survey Ads",
                    icon: Icons.add_circle,
                    color: Colors.orange,
                    targetScreen: const VendorCreateCampaignScreen(),
                  ),
                  _buildVendorCard(
                    context,
                    title: "Manage Campaigns",
                    subtitle: "Track views, pause or stop ads",
                    icon: Icons.analytics,
                    color: Colors.blue,
                    targetScreen: const VendorManageAdsScreen(),
                  ),
                  _buildVendorCard(
                    context,
                    title: "Invoices & Billing",
                    subtitle: "Download GST Invoices",
                    icon: Icons.receipt_long,
                    color: Colors.purple,
                    targetScreen: null, // Placeholder
                  ),
                  _buildVendorCard(
                    context,
                    title: "Vendor Support",
                    subtitle: "Contact Admin Team",
                    icon: Icons.headset_mic,
                    color: Colors.green,
                    targetScreen: null, // Placeholder
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF009688),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.campaign), label: "My Ads"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: "Wallet"),
        ],
      ),
    );
  }

  Widget _buildVendorCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required Color color, Widget? targetScreen}) {
    return GestureDetector(
      onTap: () {
        if (targetScreen != null) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => targetScreen));
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}