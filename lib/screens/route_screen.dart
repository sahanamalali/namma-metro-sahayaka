import 'package:flutter/material.dart';

class RouteScreen extends StatefulWidget {
  const RouteScreen({super.key});

  @override
  State<RouteScreen> createState() => _RouteScreenState();
}

class _RouteScreenState extends State<RouteScreen> {

  final List<String> stations = [

    // Purple Line
    "Whitefield",
    "Kadugodi Tree Park",
    "Pattandur Agrahara",
    "Sri Sathya Sai Hospital",
    "Nallurhalli",
    "Kundalahalli",
    "Seetharamapalya",
    "Hoodi",
    "Garudacharapalya",
    "Singayyanapalya",
    "Krishnarajapura",
    "Benniganahalli",
    "Baiyappanahalli",
    "Swami Vivekananda Road",
    "Indiranagar",
    "Halasuru",
    "Trinity",
    "MG Road",
    "Cubbon Park",
    "Vidhana Soudha",
    "Sir M Visvesvaraya",
    "Majestic",

    // Green Line
    "Peenya Industry",
    "Peenya",
    "Yeshwanthpur",
    "Rajajinagar",
    "Jayanagar",
    "Banashankari",
    "Silk Institute",
  ];

  String? source;
  String? destination;

  String result = "";

  void findRoute() {

    if (source == null || destination == null) {
      return;
    }

    if (source == destination) {

      setState(() {
        result = "You are already at $source";
      });

      return;
    }

    List<String> purpleLine = [

      "Whitefield",
      "Kadugodi Tree Park",
      "Pattandur Agrahara",
      "Sri Sathya Sai Hospital",
      "Nallurhalli",
      "Kundalahalli",
      "Seetharamapalya",
      "Hoodi",
      "Garudacharapalya",
      "Singayyanapalya",
      "Krishnarajapura",
      "Benniganahalli",
      "Baiyappanahalli",
      "Swami Vivekananda Road",
      "Indiranagar",
      "Halasuru",
      "Trinity",
      "MG Road",
      "Cubbon Park",
      "Vidhana Soudha",
      "Sir M Visvesvaraya",
      "Majestic",
    ];

    List<String> greenLine = [

      "Peenya Industry",
      "Peenya",
      "Yeshwanthpur",
      "Rajajinagar",
      "Majestic",
      "Jayanagar",
      "Banashankari",
      "Silk Institute",
    ];

    // Purple Line
    if (purpleLine.contains(source) &&
        purpleLine.contains(destination)) {

      int start = purpleLine.indexOf(source!);
      int end = purpleLine.indexOf(destination!);

      int stops = (start - end).abs();

      setState(() {

        result =
            "Purple Line\n"
            "Stops: $stops\n"
            "Approx Fare: ₹${stops * 5}";

      });

      return;
    }

    // Green Line
    if (greenLine.contains(source) &&
        greenLine.contains(destination)) {

      int start = greenLine.indexOf(source!);
      int end = greenLine.indexOf(destination!);

      int stops = (start - end).abs();

      setState(() {

        result =
            "Green Line\n"
            "Stops: $stops\n"
            "Approx Fare: ₹${stops * 5}";

      });

      return;
    }

    // Interchange
    setState(() {

      result =
          "Interchange at Majestic\n"
          "Approx Fare: ₹50";

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Route Finder"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            DropdownButtonFormField<String>(

              decoration: const InputDecoration(
                labelText: "Select Source Station",
                border: OutlineInputBorder(),
              ),

              items: stations.map((station) {

                return DropdownMenuItem(
                  value: station,
                  child: Text(station),
                );

              }).toList(),

              onChanged: (value) {

                setState(() {
                  source = value;
                });

              },
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(

              decoration: const InputDecoration(
                labelText: "Select Destination Station",
                border: OutlineInputBorder(),
              ),

              items: stations.map((station) {

                return DropdownMenuItem(
                  value: station,
                  child: Text(station),
                );

              }).toList(),

              onChanged: (value) {

                setState(() {
                  destination = value;
                });

              },
            ),

            const SizedBox(height: 30),

            ElevatedButton(

              onPressed: findRoute,

              child: const Text("Find Route"),
            ),

            const SizedBox(height: 30),

            Text(
              result,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}