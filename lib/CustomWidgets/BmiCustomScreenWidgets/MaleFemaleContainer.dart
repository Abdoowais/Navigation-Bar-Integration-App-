import 'package:flutter/material.dart';
import 'package:flutter_application_1/CustomWidgets/BmiCustomScreenWidgets/CustomTopContainer.dart';

class MaleFemaleContainer extends StatefulWidget {
  const MaleFemaleContainer({super.key});

  @override
  State<MaleFemaleContainer> createState() => _MaleFemaleContainerState();
}

class _MaleFemaleContainerState extends State<MaleFemaleContainer> {
  String? selected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                setState(() {
                  selected = "male";
                });
              },
              child: CustomContainer(
                icons: Icons.male,
                color: selected == "male" ? Colors.lightBlue : Colors.grey,
                tilte: 'Male',
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                setState(() {
                  selected = "female";
                });
              },
              child: CustomContainer(
                icons: Icons.female,
                color: selected == "female" ? Colors.pink : Colors.grey,
                tilte: 'Female',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
