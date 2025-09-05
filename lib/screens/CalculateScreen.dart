import 'package:flutter/material.dart';
import 'package:flutter_application_1/CustomWidgets/BmiCustomScreenWidgets/AppBarTitle.dart';

class CalculateScreen extends StatelessWidget {
  final double bmi;

  const CalculateScreen({super.key, required this.bmi});

  String getResultText() {
    if (bmi < 18.5) {
      return "You are Underweight ";
    } else if (bmi >= 18.5 && bmi < 25) {
      return "You have a Normal Body Weight ";
    } else if (bmi >= 25 && bmi < 30) {
      return "You are Overweight ";
    } else {
      return "You are Obese ";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff24263B),
      appBar: AppBar(
        backgroundColor: const Color(0xff24263B),
        title: const AppBarTitle(),
      ),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Your Result",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Container(
              height: 505,
              width: 320,
              decoration: BoxDecoration(
                color: const Color(0xff333244),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "BMI Result",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      bmi.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Text(
                      getResultText(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xff8B8C9E),
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
