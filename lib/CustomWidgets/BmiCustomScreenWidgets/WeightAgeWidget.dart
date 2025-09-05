import 'package:flutter/material.dart';

class WeightAge extends StatefulWidget {
  const WeightAge({super.key, required this.title});
  final String title;

  @override
  State<WeightAge> createState() => _WeightAgeState();
}

class _WeightAgeState extends State<WeightAge> {
  int value = 60;

  @override
  Widget build(BuildContext context) {
    return Container( 
      height: 180,
      width: 155,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 45, 47, 70),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              widget.title,
              style: TextStyle(color: Colors.grey, fontSize: 22),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              value.toString(),
              style: TextStyle(color: Colors.white, fontSize: 40),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 5),
                      color: Colors.black.withValues(alpha: .5),
                      spreadRadius: 2,
                      blurRadius: 4,
                    ),
                  ],
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: IconButton(
                  icon: Icon(Icons.add),
                  color: Colors.white,
                  onPressed: () {
                    setState(() {
                      value++;
                    });
                  },
                ),
              ),
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 5),
                      color: Colors.black.withValues(alpha: .5),
                      spreadRadius: 2,
                      blurRadius: 4,
                    ),
                  ],
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: IconButton(
                  icon: Icon(Icons.remove),
                  color: Colors.white,
                  onPressed: () {
                    setState(() {
                      value--;
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
