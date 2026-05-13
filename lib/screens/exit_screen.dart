import 'package:flutter/material.dart';

class ExitScreen extends StatelessWidget {
  const ExitScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Exit Guide"),
      ),

      body: ListView(

        padding: const EdgeInsets.all(20),

        children: const [

          ListTile(
            title: Text("Majestic"),
            subtitle: Text("Exit Gate 3 → KSRTC Bus Stand"),
          ),

          ListTile(
            title: Text("MG Road"),
            subtitle: Text("Exit Gate 1 → Church Street"),
          ),

          ListTile(
            title: Text("Jayanagar"),
            subtitle: Text("Exit Gate 2 → Shopping Complex"),
          ),

          ListTile(
            title: Text("Silk Institute"),
            subtitle: Text("Exit Gate 1 → Bus Stop"),
          ),
        ],
      ),
    );
  }
}