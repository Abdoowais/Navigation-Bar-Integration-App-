import 'package:flutter/material.dart';

class Registernowwidget extends StatelessWidget {
  const Registernowwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 50),
      child: Row(
        children: [
          Text(
            "Don't Have An Account ? ",
            style: TextStyle(fontSize: 18, color: Color(0xffa2a2a2)),
          ),
          Text(
            "Register Now",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Color.fromARGB(255, 62, 97, 167),
            ),
          ),
        ],
      ),
    );
  }
}
