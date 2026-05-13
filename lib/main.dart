import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/route_screen.dart';
import 'screens/fare_screen.dart';
import 'screens/exit_screen.dart';
import 'screens/ai_screen.dart';
import 'screens/map_screen.dart';
import 'screens/timing_screen.dart';

void main() {
  runApp(const MetroApp());
}

class MetroApp extends StatelessWidget {

  const MetroApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Namma Metro Sahaya',

      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),

      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {

  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool isKannada = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        centerTitle: true,

        backgroundColor: Colors.white,

        elevation: 0,

        title: Text(

          isKannada
              ? "ನಮ್ಮ ಮೆಟ್ರೋ ಸಹಾಯಕ"
              : "Namma Metro Sahayaka",

          style: GoogleFonts.poppins(

            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
        ),
      ),

      body: Container(

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            colors: [
              Color(0xFFF3E5F5),
              Color(0xFFD1C4E9),
            ],

            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SingleChildScrollView(

          child: Padding(

            padding: const EdgeInsets.all(20),

            child: Column(

              children: [

                Align(

                  alignment: Alignment.topRight,

                  child: ElevatedButton(

                    onPressed: () {

                      setState(() {
                        isKannada = !isKannada;
                      });
                    },

                    child: Text(
                      isKannada
                          ? "English"
                          : "ಕನ್ನಡ",
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Text(

                  isKannada
                      ? "ನಿಮ್ಮ ಸ್ಮಾರ್ಟ್ ಬೆಂಗಳೂರು ಮೆಟ್ರೋ ಮಾರ್ಗದರ್ಶಿ"
                      : "Your Smart Bengaluru Metro Guide",

                  style: GoogleFonts.poppins(

                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 25),

                ClipRRect(

                  borderRadius: BorderRadius.circular(20),

                  child: Image.asset(

                    'assets/images/metro.jpg',

                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 30),

                buildButton(

                  context,

                  isKannada
                      ? "ಮೆಟ್ರೋ ಮಾರ್ಗ ಹುಡುಕಿ"
                      : "Find Metro Route",

                  Icons.route,

                  const RouteScreen(),
                ),

                const SizedBox(height: 20),

                buildButton(

                  context,

                  isKannada
                      ? "ದರ ಮಾಹಿತಿ"
                      : "Metro Fare",

                  Icons.currency_rupee,

                  const FareScreen(),
                ),

                const SizedBox(height: 20),

                buildButton(

                  context,

                  isKannada
                      ? "ನಿರ್ಗಮನ ಮಾರ್ಗದರ್ಶಿ"
                      : "Exit Guide",

                  Icons.exit_to_app,

                  const ExitScreen(),
                ),

                const SizedBox(height: 20),

                buildButton(

                  context,

                  isKannada
                      ? "AI ಸಹಾಯಕ"
                      : "AI Assistant",

                  Icons.smart_toy,

                  const AIScreen(),
                ),

                const SizedBox(height: 20),

                buildButton(

                  context,

                  isKannada
                      ? "ಮೆಟ್ರೋ ನಕ್ಷೆ"
                      : "Metro Map",

                  Icons.map,

                  const MapScreen(),
                ),

                const SizedBox(height: 20),

                buildButton(

                  context,

                  isKannada
                      ? "ಮೆಟ್ರೋ ಸಮಯ"
                      : "Metro Timings",

                  Icons.access_time,

                  const TimingScreen(),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildButton(

      BuildContext context,
      String text,
      IconData icon,
      Widget screen,
      ) {

    return SizedBox(

      width: double.infinity,

      child: ElevatedButton.icon(

        style: ElevatedButton.styleFrom(

          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,

          padding: const EdgeInsets.symmetric(
            vertical: 18,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          elevation: 8,
        ),

        onPressed: () {

          Navigator.push(

            context,

            MaterialPageRoute(
              builder: (context) => screen,
            ),
          );
        },

        icon: Icon(icon),

        label: Text(

          text,

          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}