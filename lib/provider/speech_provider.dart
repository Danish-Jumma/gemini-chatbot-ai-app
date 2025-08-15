import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechProvider with ChangeNotifier {
  final SpeechToText _speech = SpeechToText();
  bool _isListening = false;
  String _recognizedText = '';

  bool get isListening => _isListening;
  String get recognizedText => _recognizedText;

  Future<void> initSpeech() async {
    await _speech.initialize();
  }

  void startListening({required Function(String) onResult}) async {
    _isListening = true;
    notifyListeners();

    _speech.listen(
      listenMode: ListenMode.confirmation,
      onResult: (result) {
        _recognizedText = result.recognizedWords;
        onResult(_recognizedText); // Call the callback to update TextField
        notifyListeners();
      },
    );
  }

  void stopListening() {
    _isListening = false;
    _speech.stop();
    notifyListeners();
  }
}
