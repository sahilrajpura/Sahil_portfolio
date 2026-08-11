import 'dart:convert';
import 'dart:io';

void main() async {
  final apiKey = Platform.environment['GEMINI_API_KEY'] ?? 'YOUR_API_KEY';
  final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models?key=' + apiKey);
  
  final request = await HttpClient().getUrl(url);
  final response = await request.close();
  
  final responseBody = await response.transform(utf8.decoder).join();
  print('Response Status: ' + response.statusCode.toString());
  print('Models: ' + responseBody);
}
