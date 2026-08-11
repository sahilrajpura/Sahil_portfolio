import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';

void main() async {
  final apiKey = Platform.environment['GEMINI_API_KEY'] ?? 'YOUR_API_KEY';
  try {
    final model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: apiKey);
    final response = await model.generateContent([Content.text('hi')]);
    print('1.5-flash SUCCESS: ${response.text}');
  } catch (e) {
    print('1.5-flash ERROR: $e');
  }

  try {
    final model = GenerativeModel(model: 'gemini-pro', apiKey: apiKey);
    final response = await model.generateContent([Content.text('hi')]);
    print('pro SUCCESS: ${response.text}');
  } catch (e) {
    print('pro ERROR: $e');
  }
}
