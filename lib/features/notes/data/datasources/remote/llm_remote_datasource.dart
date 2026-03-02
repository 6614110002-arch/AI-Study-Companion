import '../../../../../core/error/exceptions.dart';
import '../../../../../core/network/dio_client.dart';
import '../../../../../core/utils/constants.dart';

abstract class LlmRemoteDatasource {
  Future<String> summarizeText(String content);
}

class LlmRemoteDatasourceImpl implements LlmRemoteDatasource {
  final DioClient _dioClient;

  LlmRemoteDatasourceImpl(this._dioClient);

  @override
  Future<String> summarizeText(String content) async {
    try {
      final response = await _dioClient.post(
        AppConstants.geminiGenerateEndpoint,
        data: {
          'contents': [
            {
              'parts': [
                {
                  'text': '${AppConstants.summaryPrompt}$content',
                },
              ],
            },
          ],
          'generationConfig': {
            'maxOutputTokens': AppConstants.maxSummaryTokens,
            'temperature': 0.3,
          },
        },
      );

      // ── Parse Gemini response ──────────────────
      final candidates = response.data['candidates'] as List?;
      if (candidates == null || candidates.isEmpty) {
        throw const ServerException(message: 'No response from AI.');
      }

      final text = candidates[0]['content']['parts'][0]['text'] as String?;
      if (text == null || text.isEmpty) {
        throw const ServerException(message: 'Empty response from AI.');
      }

      return text.trim();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(message: 'Failed to summarize text: $e');
    }
  }
}