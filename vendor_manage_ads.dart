import 'package:flutter/material.dart';

class VendorManageAdsScreen extends StatefulWidget {
  const VendorManageAdsScreen({super.key});

  @override
  State<VendorManageAdsScreen> createState() => _VendorManageAdsScreenState();
}

class _VendorManageAdsScreenState extends State<VendorManageAdsScreen> {
  // Mock Data mimicking LocalStorage
  List<Map<String, dynamic>> myAds = [
    {
      "id": "CAM-101",
      "title": "Diwali Sale Banner",
      "type": "Frame",
      "status": "Active",
      "viewsCurrent": 450,
      "viewsTarget": 1000,
      "budget": "₹ 1,000",
      "date": "10 Jan 2026"
    },
    {
      "id": "CAM-102",
      "title": "New Product Video",
      "type": "Video",
      "status": "Paused",
      "viewsCurrent": 120,
      "viewsTarget": 500,
      "budget": "₹ 2,500",
      "date": "12 Jan 2026"
    },
  ];

  void _toggleStatus(int index) {
    setState(() {
      if (myAds[index]['status'] == "Active") {
        myAds[index]['status'] = "Paused";
      } else {
        myAds[index]['status'] = "Active";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00796B), // Teal
        title: const Text("Manage Campaigns", style: TextStyle(color: Colors.white)),
        leading: const BackButton(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: myAds.length,
        itemBuilder: (context, index) {
          final ad = myAds[index];
          double progress = ad['viewsCurrent'] / ad['viewsTarget'];

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
              border: Border(left: BorderSide(
                color: ad['status'] == "Active" ? Colors.green : Colors.orange, 
                width: 5
              )),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(ad['type'], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: ad['status'] == "Active" ? Colors.green.shade50 : Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        ad['status'], 
                        style: TextStyle(
                          fontSize: 10, 
                          fontWeight: FontWeight.bold,
                          color: ad['status'] == "Active" ? Colors.green : Colors.orange
                        )
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                
                Text(ad['title'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text("Date: ${ad['date']} • Budget: ${ad['budget']}", style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                
                const SizedBox(height: 15),
                
                // Progress Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Views: ${ad['viewsCurrent']} / ${ad['viewsTarget']}", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    Text("${(progress * 100).toStringAsFixed(0)}%", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 5),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation(const Color(0xFF00796B)),
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),

                const SizedBox(height: 15),

                // Actions
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _toggleStatus(index),
                        icon: Icon(
                          ad['status'] == "Active" ? Icons.pause : Icons.play_arrow,
                          size: 16,
                        ),
                        label: Text(ad['status'] == "Active" ? "Pause" : "Resume"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: ad['status'] == "Active" ? Colors.orange : Colors.green,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {}, // Delete logic
                        icon: const Icon(Icons.delete, size: 16),
                        label: const Text("Delete"),
                        style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}