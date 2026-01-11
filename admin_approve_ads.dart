import 'package:flutter/material.dart';

class AdminApproveAdsScreen extends StatefulWidget {
  const AdminApproveAdsScreen({super.key});

  @override
  State<AdminApproveAdsScreen> createState() => _AdminApproveAdsScreenState();
}

class _AdminApproveAdsScreenState extends State<AdminApproveAdsScreen> {
  // Mock Data (In real app, this comes from Database)
  List<Map<String, dynamic>> pendingAds = [
    {
      "id": "FRA4921",
      "type": "Frame",
      "date": "11/01/2026",
      "title": "Diwali Sale Offer",
      "category": "Shopping",
      "budget": "₹ 236.00",
      "target": "200 Views",
    },
    {
      "id": "VID8821",
      "type": "Video",
      "date": "10/01/2026",
      "title": "New Car Launch",
      "category": "Automobile",
      "budget": "₹ 500.00",
      "target": "100 Views",
    },
  ];

  void _handleAction(int index, bool isApproved) {
    setState(() {
      pendingAds.removeAt(index); // Remove from list
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isApproved ? "Ad Approved & Live! ✅" : "Ad Rejected ❌"),
        backgroundColor: isApproved ? Colors.green : Colors.red,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D3436), // Admin Dark
        title: const Text("Pending Approvals", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: pendingAds.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: pendingAds.length,
              itemBuilder: (context, index) {
                final ad = pendingAds[index];
                return _buildAdCard(ad, index);
              },
            ),
    );
  }

  Widget _buildAdCard(Map<String, dynamic> ad, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: const Border(left: BorderSide(color: Colors.orange, width: 5)), // Orange border for pending
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(6)),
                child: Text("${ad['type']} AD", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
              ),
              Text(ad['date'], style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          
          Text(ad['title'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
          Text("📂 ${ad['category']}", style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          
          const SizedBox(height: 12),

          // Details Box
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFF9F9F9), borderRadius: BorderRadius.circular(8)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _detailItem(ad['budget'], "Budget"),
                _detailItem(ad['target'], "Target"),
                _detailItem("#${ad['id']}", "ID"),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _handleAction(index, false),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD63031), // Red
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("Reject"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _handleAction(index, true),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00B894), // Teal Green
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("Approve"),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _detailItem(String val, String label) {
    return Column(
      children: [
        Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle_outline, size: 60, color: Colors.grey),
          const SizedBox(height: 10),
          const Text("No pending ads.", style: TextStyle(color: Colors.grey, fontSize: 16)),
          Text("Good job! 🎉", style: TextStyle(color: Colors.grey[400], fontSize: 12)),
        ],
      ),
    );
  }
}