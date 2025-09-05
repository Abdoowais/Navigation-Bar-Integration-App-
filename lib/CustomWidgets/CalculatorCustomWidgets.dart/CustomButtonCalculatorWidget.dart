import 'package:flutter/material.dart';

class CustomButtonCalculatorWidget extends StatelessWidget {
  const CustomButtonCalculatorWidget({
    super.key,
    required this.iconData,
    required this.ontap,
  });
  final IconData iconData;
  final VoidCallback ontap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,

      child: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(blurRadius: 6, offset: Offset(1, 4), color: Colors.black),
          ],
          borderRadius: BorderRadius.circular(15),
          color: const Color(0xffeddcff),
        ),
        child: Icon(iconData, size: 15),
      ),
    );
  }
}
