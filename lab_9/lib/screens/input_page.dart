import 'package:flutter/material.dart';
import '../widgets/reusable_card.dart';
import 'result_page.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  double height = 170;
  double weight = 60;

  void calculateBMI() {
    double bmi = weight / ((height / 100) * (height / 100));
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ResultPage(bmiResult: bmi)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI CALCULATOR')),
      body: Column(
        children: [
          Expanded(
            child: ReusableCard(
              color: Colors.blueGrey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('HEIGHT (cm)', style: TextStyle(fontSize: 18)),
                  Text(
                    height.toInt().toString(),
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Slider(
                    value: height,
                    min: 100,
                    max: 220,
                    onChanged: (value) {
                      setState(() {
                        height = value;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ReusableCard(
              color: Colors.blueGrey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('WEIGHT (kg)', style: TextStyle(fontSize: 18)),
                  Text(
                    weight.toInt().toString(),
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Slider(
                    value: weight,
                    min: 30,
                    max: 150,
                    onChanged: (value) {
                      setState(() {
                        weight = value;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: calculateBMI,
            child: Container(
              height: 60,
              color: Colors.pink,
              child: const Center(
                child: Text(
                  'CALCULATE',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
