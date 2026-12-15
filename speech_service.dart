import 'package:flutter_tts/flutter_tts.dart';

class SpeechService {
  static final FlutterTts _tts = FlutterTts();

  static Future<void> speakEnglish(String text) async {
    await _tts.stop();
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.38);
    await _tts.setPitch(1.08);
    await _tts.speak(text);
  }

  static Future<void> speakArabic(String text) async {
    await _tts.stop();
    await _tts.setLanguage('ar');
    await _tts.setSpeechRate(0.40);
    await _tts.setPitch(1.05);
    await _tts.speak(text);
  }

  static Future<void> stop() => _tts.stop();
}
