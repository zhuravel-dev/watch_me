import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watch_me/ai/service.dart';

final openAIServiceProvider = Provider<OpenAIService>((ref) {
  final apiKey = dotenv.env['API_KEY'] ?? '';
  return OpenAIService(apiKey: apiKey);
});
