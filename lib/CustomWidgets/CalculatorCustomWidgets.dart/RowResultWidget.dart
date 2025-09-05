import 'package:flutter/material.dart';

class RowResultwidget extends StatelessWidget {
  const RowResultwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          margin: EdgeInsets.only(top: 40),
          height: 30,
          width: 30,
          decoration: BoxDecoration(color: Color(0xff014e41)),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 50),
          child: Text(
            "Result=0",
            style: TextStyle(fontSize: 20, color: Colors.black),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 50),
          height: 30,
          width: 30,
          decoration: BoxDecoration(color: Color(0xff014e41)),
        ),
      ],
    );
  }
}
