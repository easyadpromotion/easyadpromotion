import 'package:flutter/material.dart';

class UserTakeSurveyScreen extends StatefulWidget {
  const UserTakeSurveyScreen({super.key});

  @override
  State<UserTakeSurveyScreen> createState() => _UserTakeSurveyScreenState();
}

class _UserTakeSurveyScreenState extends State<UserTakeSurveyScreen> {
  int currentQuestion = 0;
  int selectedOption = -1;
  
  final List<Map<String, dynamic>> questions = [
    {
      "q": "Which brand of smartphone do you use?",
      "opts": ["Samsung", "Apple", "Xiaomi", "Other"]
    },
    {
      "q": "How often do you shop online?",
      "opts": ["Daily", "Weekly", "Monthly", "Rarely"]
    },
    {
      "q": "What is your age group?",
      "opts": ["18-24", "25-34", "35-50", "50+"]
    },
  ];

  void _next() {
    if (selectedOption == -1) return;
    
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedOption = -1; // Reset selection
      });
    } else {
      // Finish
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Survey Completed! ₹50.00 Added."), backgroundColor: Colors.green),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double progress = (currentQuestion + 1) / questions.length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation(Colors.blue),
            minHeight: 8,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${currentQuestion + 1} of ${questions.length}",
              style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Text(
              questions[currentQuestion]['q'],
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3),
            ),
            const SizedBox(height: 30),
            
            // Options List
            Expanded(
              child: ListView.builder(
                itemCount: questions[currentQuestion]['opts'].length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedOption == index;
                  return GestureDetector(
                    onTap: () => setState(() => selectedOption = index),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue.shade50 : Colors.white,
                        border: Border.all(
                          color: isSelected ? Colors.blue : Colors.grey.shade300,
                          width: 2
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                            color: isSelected ? Colors.blue : Colors.grey,
                          ),
                          const SizedBox(width: 15),
                          Text(
                            questions[currentQuestion]['opts'][index],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              color: isSelected ? Colors.blue : Colors.black87
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Next Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: selectedOption != -1 ? _next : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  currentQuestion == questions.length - 1 ? "Submit Survey" : "Next Question",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}