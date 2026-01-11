import 'package:flutter/material.dart';

class AdminWithdrawalsScreen extends StatefulWidget {
  const AdminWithdrawalsScreen({super.key});

  @override
  State<AdminWithdrawalsScreen> createState() => _AdminWithdrawalsScreenState();
}

class _AdminWithdrawalsScreenState extends State<AdminWithdrawalsScreen> {
  // Mock Data
  List<Map<String, dynamic>> requests = [
    {"id": "WID-901", "user": "Rahul V", "amount": 500.0, "upi": "rahul@upi", "status": "Pending"},
    {"id": "WID-902", "user": "Priya S", "amount": 1200.0, "upi": "priya@paytm", "status": "Pending"},
  ];

  void _processRequest(int index, bool isApproved) {
    final req = requests[index];
    setState(() {
      requests.removeAt(index);
    });

    if (isApproved) {
      // API Call to Payment Gateway would go here
      _showMessage("✅ Approved! ₹${req['amount']} sent to ${req['upi']}", Colors.green);
    } else {
      // REFUND LOGIC (Matches HTML)
      // Logic: User.wallet += req.amount
      _showMessage("❌ Rejected! ₹${req['amount']} refunded to User Wallet.", Colors.orange);
    }
  }

  void _showMessage(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text("Manage Withdrawals", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF2D3436), // Admin Dark
        leading: const BackButton(color: Colors.white),
      ),
      body: requests.isEmpty 
        ? const Center(child: Text("No pending requests.", style: TextStyle(color: Colors.grey)))
        : ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final req = requests[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(req['user'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              Text("UPI: ${req['upi']}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                          Text("₹ ${req['amount']}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green)),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => _processRequest(index, false),
                              style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red)),
                              child: const Text("Reject & Refund"),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _processRequest(index, true),
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                              child: const Text("Approve & Pay"),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }
}