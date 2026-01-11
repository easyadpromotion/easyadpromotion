import 'package:flutter/material.dart';

class VendorCreateCampaignScreen extends StatefulWidget {
  const VendorCreateCampaignScreen({super.key});

  @override
  State<VendorCreateCampaignScreen> createState() => _VendorCreateCampaignScreenState();
}

class _VendorCreateCampaignScreenState extends State<VendorCreateCampaignScreen> {
  String selectedType = "Frame Ad";
  final TextEditingController _viewsController = TextEditingController(text: "100");
  
  // LOGIC VARIABLES
  double unitRate = 1.0;
  double subTotal = 100.0;
  double gstAmount = 18.0;
  double totalPayable = 118.0;

  void _calculateCost() {
    int views = int.tryParse(_viewsController.text) ?? 0;
    
    // Rate logic from your HTML
    if (selectedType == "Frame Ad") unitRate = 1.0;
    else if (selectedType == "Video Ad") unitRate = 2.0; // HTML says duration * 0.1, simplifying to avg
    else unitRate = 5.0; // Survey

    setState(() {
      subTotal = views * unitRate;
      gstAmount = subTotal * 0.18; // 18% GST
      totalPayable = subTotal + gstAmount;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Create Campaign", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF009688), // Teal
        leading: const BackButton(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader("1. Campaign Details"),
            _buildDropdown(),
            _buildTextField("Campaign Name", "e.g. Diwali Sale"),
            
            const SizedBox(height: 20),
            _sectionHeader("2. Budget & Targeting"),
            
            const Text("Target Views", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
            const SizedBox(height: 5),
            TextField(
              controller: _viewsController,
              keyboardType: TextInputType.number,
              onChanged: (val) => _calculateCost(), // REAL-TIME UPDATE
              decoration: InputDecoration(
                filled: true, fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                suffixText: "Views",
              ),
            ),

            const SizedBox(height: 25),
            
            // BILLING SUMMARY CARD (Matches HTML Logic)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  _row("Cost Per View", "₹ ${unitRate.toStringAsFixed(2)}"),
                  _row("Subtotal", "₹ ${subTotal.toStringAsFixed(2)}"),
                  _row("GST (18%)", "₹ ${gstAmount.toStringAsFixed(2)}", isRed: true),
                  const Divider(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Payable", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text("₹ ${totalPayable.toStringAsFixed(2)}", 
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF009688))),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Save logic would go here
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Proceeding to Payment Gateway...")));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF009688),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("PAY & PUBLISH", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF009688))),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        decoration: InputDecoration(
          labelText: label, hintText: hint,
          filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedType,
          isExpanded: true,
          items: ["Frame Ad", "Video Ad", "Survey Ad"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (val) { setState(() { selectedType = val!; _calculateCost(); }); },
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool isRed = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: isRed ? Colors.red : Colors.black87)),
        ],
      ),
    );
  }
}