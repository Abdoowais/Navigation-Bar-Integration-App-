import 'package:flutter/material.dart';
import 'package:flutter_application_1/CustomWidgets/LoginScreenWidget/RegisterNowWidget.dart';
import 'package:flutter_application_1/CustomWidgets/LoginScreenWidget/elevatedButtonWidget.dart';
import 'package:flutter_application_1/CustomWidgets/LoginScreenWidget/emailTextForm.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff446cff),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 20),
              child: Text(
                "Login",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 20),
              child: Text(
                "I hope You Have a nice Day",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(25),
                    topLeft: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 90),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: EmailTextForm(
                        hinttext: 'Your Email',

                        prefixicon: Icons.email,
                        text: false,
                      ),
                    ),
                    SizedBox(height: 25),
                    Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20),
                      child: EmailTextForm(
                        hinttext: 'Password',
                        prefixicon: Icons.lock,
                        text: true,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 20, top: 10),
                          child: Text(
                            "forget password",
                            style: TextStyle(
                              fontSize: 18,
                              color: Color.fromARGB(255, 62, 97, 167),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 50),
                    Elevatedbuttonwidget(),
                    SizedBox(height: 120),
                    Registernowwidget(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
