import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../../../../../core/error/exceptions.dart';

abstract class TextRecognitionDatasource {
  Future<String> extractTextFromImage(String imagePath);
}

class TextRecognitionDatasourceImpl implements TextRecognitionDatasource {
  final TextRecognizer _textRecognizer = TextRecognizer(
    script: TextRecognitionScript.latin,
  );

  @override
  Future<String> extractTextFromImage(String imagePath) async {
    try {
      final inputImage = InputImage.fromFile(File(imagePath));
      final recognizedText = await _textRecognizer.processImage(inputImage);

      if (recognizedText.text.isEmpty) {
        throw const TextRecognitionException(
          message: 'No text found in image.',
        );
      }

      return recognizedText.text;
    } on TextRecognitionException {
      rethrow;
    } catch (e) {
      throw TextRecognitionException(
        message: 'Text recognition failed: $e',
      );
    }
  }

  void dispose() {
    _textRecognizer.close();
  }
}