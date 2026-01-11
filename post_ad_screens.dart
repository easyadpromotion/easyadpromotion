import 'package:flutter/material.dart';

// Generic Input Field Helper
Widget _input(String label, String hint, {int lines = 1, TextInputType type = TextInputType.text}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.black54)),
        const SizedBox(height: 5),
        TextField(
          keyboardType: type,
          maxLines: lines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          ),
        ),
      ],
    ),
  );
}

class PostSurveyAdScreen extends StatefulWidget {
  const PostSurveyAdScreen({super.key});

  @override
  State<PostSurveyAdScreen> createState() => _PostSurveyAdScreenState();
}

class _PostSurveyAdScreenState extends State<PostSurveyAdScreen> {
  // Logic to add dynamic questions would go here
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // Light Blue for Surveys
      appBar: AppBar(
        title: const Text("Post Survey Ad", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF0288D1),
        leading: const BackButton(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _input("Campaign Name", "e.g. Customer Feedback"),
            _input("Target Responses", "e.g. 500", type: TextInputType.number),
            
            const SizedBox(height: 20),
            const Text("Survey Questions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            
            // Question Card 1
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
              child: Column(
                children: [
                  _input("Question 1", "Type your question..."),
                  _input("Option 1", "Answer choice..."),
                  _input("Option 2", "Answer choice..."),
                  _input("Option 3", "Answer choice..."),
                ],
              ),
            ),
            
            const SizedBox(height: 15),
            OutlinedButton.icon(
              onPressed: () {}, 
              icon: const Icon(Icons.add), 
              label: const Text("Add Another Question"),
              style: OutlinedButton.styleFrom(backgroundColor: Colors.white),
            ),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Survey Submitted!")));
                   Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0288D1)),
                child: const Text("PAY & PUBLISH", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}