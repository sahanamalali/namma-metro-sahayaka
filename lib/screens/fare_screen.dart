import 'package:flutter/material.dart';

class FareScreen extends StatefulWidget {
  const FareScreen({super.key});

  @override
  State<FareScreen> createState() => _FareScreenState();
}

class _FareScreenState extends State<FareScreen> {

  double distance = 0;
  double fare = 0;

  void calculateFare() {

    setState(() {
      fare = 10 + (distance * 2);
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Metro Fare Calculator"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            Slider(

              min: 0,
              max: 50,
              value: distance,

              onChanged: (value) {

                setState(() {
                  distance = value;
                });

              },
            ),

            Text(
              "Distance: ${distance.toInt()} km",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            ElevatedButton(

              onPressed: calculateFare,

              child: const Text("Calculate Fare"),
            ),

            const SizedBox(height: 20),

            Text(
              "Estimated Fare: ₹${fare.toInt()}",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}