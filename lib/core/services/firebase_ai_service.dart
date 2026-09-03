import 'dart:convert';
import 'dart:io';

import 'package:firebase_ai/firebase_ai.dart';

class FirebaseAiService {
  final GenerativeModel _model;

  FirebaseAiService()
      : _model = FirebaseAI.googleAI().generativeModel(
          model: 'gemini-3.5-flash',
          generationConfig: GenerationConfig(
            responseMimeType: 'application/json',
          ),
        );

  static const String _promptInstruction = '''
Analyze the food description or image. Return ONLY a valid raw JSON object:
{
  "food_name": "Scrambled Eggs with Avocado Toast",
  "calories": 420,
  "protein_g": 18.5,
  "carbs_g": 24.0,
  "fat_g": 26.0,
  "serving_size": "2 eggs, 1 slice toast, 1/2 avocado",
  "meal_type": "Breakfast"
}
''';

  Future<Map<String, dynamic>?> analyzeTextPrompt(String userText) async {
    try {
      final prompt = '$_promptInstruction\n\nUser input: $userText';
      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text;
      if (text != null) {
        return _parseJsonResponse(text);
      }
    } catch (e) {
      print('Error in analyzeTextPrompt: $e');
    }
    return null;
  }

  Future<Map<String, dynamic>?> analyzeImageFile(
    File imageFile, [
    String? optionalText,
  ]) async {
    try {
      final imageBytes = await imageFile.readAsBytes();
      final extension = imageFile.path.split('.').last.toLowerCase();
      String mimeType = 'image/jpeg';
      if (extension == '.png') {
        mimeType = 'image/png';
      } else if (extension == '.webp') {
        mimeType = 'image/webp';
      } else if (extension == '.heic') {
        mimeType = 'image/heic';
      } else if (extension == '.heif') {
        mimeType = 'image/heif';
      }

      final promptParts = <Part>[
        TextPart('$_promptInstruction\n\nUser input: ${optionalText ?? "Analyze this meal."}'),
        InlineDataPart(mimeType, imageBytes),
      ];

      final response = await _model.generateContent([
        Content.multi(promptParts)
      ]);
      final text = response.text;
      if (text != null) {
        return _parseJsonResponse(text);
      }
    } catch (e) {
      print('Error in analyzeImageFile: $e');
    }
    return null;
  }

  Map<String, dynamic>? _parseJsonResponse(String text) {
    try {
      final cleanedText = text.replaceAll('```json', '').replaceAll('```', '').trim();
      return jsonDecode(cleanedText) as Map<String, dynamic>;
    } catch (e) {
      print('Failed to parse JSON response: $e\nResponse text: $text');
      return null;
    }
  }
}
