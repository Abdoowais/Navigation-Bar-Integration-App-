import 'package:flutter/material.dart';

class CustomTextFormContainer extends StatelessWidget {
  const CustomTextFormContainer({
    super.key,
    required this.num1controller,
    required this.num2controller,
  });
  final TextEditingController num1controller;
  final TextEditingController num2controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
        color: Color(0xff007c6a),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextFormField(
              style: TextStyle(fontSize: 30),

              keyboardType: TextInputType.number,
              controller: num1controller,
              decoration: const InputDecoration(
                hintText: "num1",
                hintStyle: TextStyle(color: Color(0xff5a6064)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(width: 3, color: Color(0xff000c09)),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextFormField(
              style: TextStyle(fontSize: 30),
              keyboardType: TextInputType.number,
              controller: num2controller,
              decoration: const InputDecoration(
                hintText: "num2",
                hintStyle: TextStyle(color: Color(0xff5a6064)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  borderSide: BorderSide(
                    width: 3,
                    color: Color.fromARGB(255, 120, 120, 120),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
