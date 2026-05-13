import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {

  static Future<String> askAI(String prompt) async {

    const apiKey = "AIzaSyAHsb0qHV83PobKqK2M5gLx4Q5oFhC5r5Q";

    final response = await http.post(

      Uri.parse(
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey",
      ),

      headers: {
        "Content-Type": "application/json",
      },


      body: jsonEncode({

        "contents": [
          {
            "parts": [
              {
                "text":
                  """
                  You are Namma Metro Sahayaka, an AI assistant for Bengaluru Metro users.

                  Answer clearly and shortly.

                  Help with:
                  - metro routes
                  - interchange stations
                  - nearest station
                  - metro fare
                  - exit gates
                  - timings
                  - tourist places
                  - hospitals
                  - bus connections

                  If user asks non-metro questions, politely say:
                  'I mainly help with Namma Metro information.'

                  User question:
                  $prompt
                  """
              }
            ]
          }
        ]
      }),
    );
    print(response.body);
    final data = jsonDecode(response.body);

    print(data);

    if (data['candidates'] != null) {

      return data['candidates'][0]['content']['parts'][0]['text'];

    } else {

      return "AI service is busy now. Please try again later.";

    }
  }
}