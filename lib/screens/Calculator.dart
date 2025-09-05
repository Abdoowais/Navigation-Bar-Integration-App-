import 'package:flutter/material.dart';
import 'package:flutter_application_1/CustomWidgets/CalculatorCustomWidgets.dart/CustomButtonCalculatorWidget.dart';
import 'package:flutter_application_1/CustomWidgets/CalculatorCustomWidgets.dart/CustomTextFormContainer.dart';
import 'package:flutter_application_1/CustomWidgets/CalculatorCustomWidgets.dart/RowResultWidget.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key, });
 

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final TextEditingController num1controller = TextEditingController();
  final TextEditingController num2controller = TextEditingController();
  int? result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xff154844)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomTextFormContainer(
            num1controller: num1controller,
            num2controller: num2controller,
          ),

          if (result != null)
            Text(
              "Result = $result",
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            )
          else
            const RowResultwidget(),

          Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xff007c6a),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButtonCalculatorWidget(
                      iconData: Icons.add,
                      ontap: () {
                        final int? n1 = int.tryParse(num1controller.text);
                        final int? n2 = int.tryParse(num2controller.text);
                        if (n1 != null && n2 != null) {
                          setState(() {
                            result = n1 + n2;
                          });
                        }
                      },
                    ),
                    CustomButtonCalculatorWidget(
                      iconData: Icons.remove,
                      ontap: () {
                        final int? n1 = int.tryParse(num1controller.text);
                        final int? n2 = int.tryParse(num2controller.text);
                        if (n1 != null && n2 != null) {
                          setState(() {
                            result = n1 - n2;
                          });
                        }
                      },
                    ),
                    CustomButtonCalculatorWidget(
                      iconData: Icons.clear,
                      ontap: () {
                        final int? n1 = int.tryParse(num1controller.text);
                        final int? n2 = int.tryParse(num2controller.text);
                        if (n1 != null && n2 != null) {
                          setState(() {
                            result = n1 * n2;
                          });
                        }
                      },
                    ),
                    CustomButtonCalculatorWidget(
                      iconData: FontAwesomeIcons.percent,
                      ontap: () {
                        final int? n1 = int.tryParse(num1controller.text);
                        final int? n2 = int.tryParse(num2controller.text);
                        if (n1 != null && n2 != null) {
                          setState(() {
                            result = n1 % n2;
                          });
                        }
                      },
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
