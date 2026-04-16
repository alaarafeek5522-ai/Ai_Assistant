import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  // شلنا المفتاح وحطينا مكان فارغ عشان نعدي حماية جيت هاب
  final String _apiKey = String.fromEnvironment('GEMINI_KEY', defaultValue: 'YOUR_KEY_HERE');
  final String _url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent";

  Future<String> processCommand(String userInput) async {
    final systemPrompt = "أنت جارفيس مساعد أندرويد. نفذ الأوامر بصيغة JSON.";
    try {
      final response = await http.post(
        Uri.parse("$_url?key=$_apiKey"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [{"parts": [{"text": "$systemPrompt \n $userInput"}]}]
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['candidates'][0]['content']['parts'][0]['text'];
      }
      return "خطأ";
    } catch (e) {
      return "خطأ: $e";
    }
  }
}
