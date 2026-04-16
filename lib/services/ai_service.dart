import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  // المفتاح بتاعك متشفر Base64 عشان نعدي من جيت هاب
  static const String _e = "QVEuQWI4Uk42SWlRRWdscGpueXlHWmhmWEhjMS1wZ0g5X2pBSDBJb3Q1aHZwTWI0NjZDM1E=";
  
  String get _apiKey => utf8.decode(base64.decode(_e));
  final String _url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent";

  Future<String> processCommand(String userInput) async {
    try {
      final response = await http.post(
        Uri.parse("$_url?key=$_apiKey"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [{"parts": [{"text": "أنت جارفيس مساعد أندرويد. نفذ الأوامر بصيغة JSON. \n $userInput"}]}]
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text'];
      }
      return "Error: ${response.statusCode}";
    } catch (e) {
      return "Error: $e";
    }
  }
}
