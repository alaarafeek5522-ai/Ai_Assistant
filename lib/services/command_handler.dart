import 'dart:convert';
import 'package:flutter/services.dart';

class CommandHandler {
  static const platform = MethodChannel('com.alaa.appname/jarvis');

  static Future<void> execute(String aiResponse) async {
    try {
      if (aiResponse.contains("{")) {
        final Map<String, dynamic> command = jsonDecode(aiResponse);
        if (command['action'] == 'TYPE_TEXT') {
          await platform.invokeMethod('typeText', {"text": command['text']});
        } else if (command['action'] == 'GO_HOME') {
          await platform.invokeMethod('goHome');
        }
      }
    } catch (e) {
      print("لم يتم العثور على أمر تنفيذي");
    }
  }
}
