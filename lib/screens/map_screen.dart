import 'package:flutter/material.dart';

class MapScreen extends StatelessWidget {

  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Metro Map"),
      ),

      body: InteractiveViewer(

        minScale: 0.5,
        maxScale: 4,

        child: Center(

          child: Image.asset(
            'assets/images/metro_map.jpg',
          ),
        ),
      ),
    );
  }
}