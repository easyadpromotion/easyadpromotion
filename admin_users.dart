import 'package:flutter/material.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  // Mock User Data
  List<Map<String, dynamic>> users = [
    {"name": "Rahul Verma", "phone": "9876543210", "wallet": "₹ 450.00", "status": "Active"},
    {"name": "Priya Singh", "phone": "7012345678", "wallet": "₹ 1,200.00", "status": "Active"},
    {"name": "Spam Bot", "phone": "0000000000", "wallet": "₹ 0.00", "status": "Blocked"},
  ];

  void _toggleBlock(int index) {
    setState(() {
      if (users[index]['status'] == "Active") {
        users[index]['status'] = "Blocked";
      } else {
        users[index]['status'] = "Active";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D3436),
        title: const Text("User Management", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(15),
            color: Colors.white,
            child: TextField(
              decoration: InputDecoration(
                hintText: "🔍 Search Users...",
                fillColor: const Color(0xFFF9F9F9),
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 15),
              ),
            ),
          ),
          
          // User List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                final bool isBlocked = user['status'] == "Blocked";
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)],
                  ),
                  child: Row(
                    children: [
                      // Avatar
                      CircleAvatar(
                        backgroundColor: isBlocked ? const Color(0xFFFFEBEE) : const Color(0xFFE0F2F1),
                        child: Icon(
                          isBlocked ? Icons.block : Icons.person,
                          color: isBlocked ? Colors.red : Colors.teal,
                        ),
                      ),
                      const SizedBox(width: 15),
                      
                      // Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(user['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                const SizedBox(width: 5),
                                _statusBadge(user['status'], isBlocked),
                              ],
                            ),
                            Text(user['phone'], style: const TextStyle(fontSize: 11, color: Colors.grey)),
                            Text("Wallet: ${user['wallet']}", style: const TextStyle(fontSize: 11, color: Colors.black87, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),

                      // Block Button
                      OutlinedButton(
                        onPressed: () => _toggleBlock(index),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.grey[700],
                          side: BorderSide(color: Colors.grey.shade300),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                        child: Text(isBlocked ? "Unblock" : "Block", style: const TextStyle(fontSize: 12)),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String status, bool isBlocked) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isBlocked ? const Color(0xFFFFEBEE) : const Color(0xFFE0F2F1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: isBlocked ? Colors.red : Colors.teal,
        ),
      ),
    );
  }
}