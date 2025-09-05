import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final IconData icons;
  final Color color;
  final String tilte;

  const CustomContainer({
    super.key,
    required this.icons,
    required this.color,
    required this.tilte,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icons, size: 60, color: Colors.white),
          const SizedBox(height: 10),
          Text(
            tilte,
            style: const TextStyle(color: Colors.white, fontSize: 20),
          ),
        ],
      ),
    );
  }
}