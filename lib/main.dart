import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController _controllerWeight = TextEditingController();
  final TextEditingController _controllerHeightFt = TextEditingController();
  final TextEditingController _controllerHeightIn = TextEditingController();
  String bmiMessage = "";

  var backColor = Colors.deepPurple.shade100;

  double _bmi = 0.0;
  void calculateBMI() {
    var wtInKg = double.tryParse(_controllerWeight.text);
    var htInFt = double.tryParse(_controllerHeightFt.text);
    var htInInch = double.tryParse(_controllerHeightIn.text);

    if (wtInKg != null && htInInch != null && htInFt != null) {
      _bmi = wtInKg * 10000 / pow(((htInFt * 12 + htInInch) * 2.54), 2);
    } else {
      setState(() {
        bmiMessage = "Please populate all the fields.";
        backColor = Colors.deepPurple.shade100;
      });
      return;
    }

    setState(() {
      if (_bmi > 25.0) {
        backColor = Colors.red;
        bmiMessage =
            "Your BMI is ${_bmi.toStringAsFixed(2)}. You are overweight.";
      } else if (_bmi < 15.0) {
        backColor = Colors.green;
        bmiMessage =
            "Your BMI is ${_bmi.toStringAsFixed(2)}. You are underweight.";
      } else {
        bmiMessage = bmiMessage =
            "Your BMI is ${_bmi.toStringAsFixed(2)}. You are perfectly healthy.";
        backColor = Colors.deepOrange.shade100;
      }
    });
  }

  @override
  void dispose() {
    _controllerWeight.dispose();
    _controllerHeightFt.dispose();
    _controllerHeightIn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: backColor,
        appBar: AppBar(
          title: Text("Your BMI", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.deepPurple.shade500,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "BMI",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              child: Column(
                children: [
                  TextField(
                    controller: _controllerWeight,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Enter your weight(in Kgs)",
                      prefixIcon: Icon(Icons.line_weight),
                    ),
                  ),
                  TextField(
                    controller: _controllerHeightFt,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Enter your height(in feet)",
                      prefixIcon: Icon(Icons.height),
                    ),
                  ),
                  TextField(
                    controller: _controllerHeightIn,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Enter your height(in inch)",
                      prefixIcon: Icon(Icons.height),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: calculateBMI,
                    child: Text(
                      "Calculate",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(6),
                      ),
                    ),
                  ),
                  Text(
                    bmiMessage,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
