import 'package:flutter/material.dart';
import 'package:flutter_application_1/CustomWidgets/BmiCustomScreenWidgets/AppBarTitle.dart';
import 'package:flutter_application_1/CustomWidgets/BmiCustomScreenWidgets/CalculateButton.dart';
import 'package:flutter_application_1/CustomWidgets/BmiCustomScreenWidgets/MaleFemaleContainer.dart';
import 'package:flutter_application_1/CustomWidgets/BmiCustomScreenWidgets/WeightAgeWidget.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required int height});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double height = 170;
  double weight = 60;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff24263B),
      appBar: AppBar(backgroundColor: Color(0xff24263B), title: AppBarTitle()),
      body: ListView(
        children: [
          MaleFemaleContainer(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xff333244),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Height = $height",
                    style: TextStyle(color: Colors.grey, fontSize: 20),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        height.toStringAsFixed(1),
                        style: TextStyle(color: Colors.white, fontSize: 40),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          "cm",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    activeColor: Colors.red,
                    inactiveColor: Colors.grey,
                    value: height,
                    min: 100,
                    max: 220,
                    divisions: 120,
                    label: height.toStringAsFixed(1),
                    onChanged: (double newValue) {
                      setState(() {
                        height = newValue;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(child: WeightAge(title: 'weight = $weight')),
                SizedBox(width: 15),
                Expanded(child: WeightAge(title: 'Age')),
              ],
            ),
          ),
          CalculateButton(height: height, weight: weight),
        ],
      ),
    );
  }
}
