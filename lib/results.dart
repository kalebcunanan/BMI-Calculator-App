import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'reusable_card.dart';

class Results extends StatelessWidget {
  const Results({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    String name = args["nameKey"];
    double height = args["heightKey"];
    double weight = args["weightKey"];
    int age = args["ageKey"];

    double bmi = weight / (height * height);
    String category = "";

    if (bmi < 18.5) {
      category = "UNDERWEIGHT";
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      category = "NORMAL";
    } else if (bmi >= 25 && bmi <= 29.9) {
      category = "OVERWEIGHT";
    } else {
      category = "VERY OVERWEIGHT";
    }

    String qrData = "Your BMI is ${bmi.toStringAsFixed(2)} - $category";

    return Scaffold(
      appBar: AppBar(
        title: Text("BMI Calculator"),
        backgroundColor: Colors.grey.shade100,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hello, $name, $age years old.", style: TextStyle(fontSize: 22)),
                Text("Here's your BMI result:", style: TextStyle(fontSize: 22)),
              ],
            ),
          ),

          Expanded(
            child: ReusableCard(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(category, style: TextStyle(fontSize: 24, color: Colors.teal, fontWeight: FontWeight.bold)),
                  Text(bmi.toStringAsFixed(2), style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold)),

                  QrImageView(
                    data: qrData,
                    version: QrVersions.auto,
                    size: 200.0,
                  ),
                ],
              ),
            ),
          ),


          Container(
            width: double.infinity,
            height: 80,
            child: TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.teal.shade400,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.zero),
                ),
              ),
              child: Text(
                "RE-CALCULATE",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }
}