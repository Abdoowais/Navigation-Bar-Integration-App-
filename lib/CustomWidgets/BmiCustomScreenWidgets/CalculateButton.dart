import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/CalculateScreen.dart';

class CalculateButton extends StatelessWidget {
  final double height;
  final double weight;

  const CalculateButton({
    super.key,
    required this.height,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        double bmi = weight / ((height / 100) * (height / 100));

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CalculateScreen(bmi: bmi)),
        );
      },
      child: Container(
        height: 80,
        width: double.infinity,
        decoration: const BoxDecoration(color: Color(0xffE83D67)),
        child: const Center(
          child: Text(
            "Calculate",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
