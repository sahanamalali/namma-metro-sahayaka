import 'package:flutter/material.dart';

class TimingScreen extends StatelessWidget {

  const TimingScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Metro Timings"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [

            Text(
              "Weekdays",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "First Metro: 5:00 AM",
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 10),

            Text(
              "Last Metro: 11:00 PM",
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 30),

            Text(
              "Sunday & Holidays",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "First Metro: 7:00 AM",
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 10),

            Text(
              "Last Metro: 11:00 PM",
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}