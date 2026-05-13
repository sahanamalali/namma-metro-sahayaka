import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../services/gemini_service.dart';

class AIScreen extends StatefulWidget {

  const AIScreen({super.key});

  @override
  State<AIScreen> createState() => _AIScreenState();
}

class _AIScreenState extends State<AIScreen> {

  late stt.SpeechToText speech;

  bool isListening = false;

  final TextEditingController controller =
      TextEditingController();

  String answer = "";

  @override
  void initState() {

    super.initState();

    speech = stt.SpeechToText();
  }

  void askAI() async {

    String question = controller.text;

    if (question.isEmpty) {
      return;
    }

    setState(() {
      answer = "Thinking...";
    });

    try {

      String response =
          await GeminiService.askAI(question);

      setState(() {
        answer = response;
      });

    } catch (e) {

      setState(() {
        answer = "AI Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("AI Assistant"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: SingleChildScrollView(

          child: Column(

            children: [

              TextField(

                controller: controller,

                decoration: const InputDecoration(
                  labelText: "Ask your metro question",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(

                onPressed: askAI,

                child: const Text("Ask"),
              ),

              const SizedBox(height: 20),

              IconButton(

                icon: Icon(
                  isListening
                      ? Icons.mic
                      : Icons.mic_none,
                  size: 40,
                ),

                onPressed: () async {

                  if (!isListening) {

                    bool available =
                        await speech.initialize();

                    if (available) {

                      setState(() {
                        isListening = true;
                      });

                      speech.listen(

                        onResult: (result) {

                          setState(() {
                            controller.text =
                                result.recognizedWords;
                          });
                        },
                      );
                    }

                  } else {

                    setState(() {
                      isListening = false;
                    });

                    speech.stop();
                  }
                },
              ),

              const SizedBox(height: 30),

              Text(
                answer,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}