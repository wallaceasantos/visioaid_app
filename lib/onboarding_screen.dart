import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:vibration/vibration.dart';
// import 'detection_screen.dart'; // Temporariamente desativado

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  OnboardingScreenState createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
  final FlutterTts flutterTts = FlutterTts();
  final SpeechToText speechToText = SpeechToText();

  @override
  void initState() {
    super.initState();
    _speakOnboardingMessage();
  }

  Future<void> _speakOnboardingMessage() async {
    await flutterTts.setLanguage("pt-BR");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(
      "Olá! Eu sou o VisioAid. Toque na tela para iniciar o cadastro por voz.",
    );
  }

  void _startVoiceRegistration() async {
    Vibration.vibrate(duration: 100);
    bool available = await speechToText.initialize();
    if (available) {
      await flutterTts.speak("Por favor, diga seu nome e uma frase secreta.");
      speechToText.listen(
        onResult: (result) {
          if (result.finalResult) {
            _saveCredentialsAndNavigate(result.recognizedWords);
          }
        },
      );
    }
  }

  Future<void> _saveCredentialsAndNavigate(String recognizedWords) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_credentials', recognizedWords);
    _navigateToDetectionScreen();
  }

  void _navigateToDetectionScreen() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('Visão Geral')),
          body: const Center(
            child: Text(
              'Tela de Detecção (Temporariamente Desativada)',
              style: TextStyle(color: Colors.white, fontSize: 18.0),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _startVoiceRegistration,
        child: Semantics(
          label: "Iniciar cadastro por voz",
          button: true,
          child: Container(
            color: Colors.black,
            width: double.infinity,
            height: double.infinity,
            alignment: Alignment.center,
            child: const Text(
              'Toque para iniciar',
              style: TextStyle(color: Colors.white, fontSize: 24.0),
            ),
          ),
        ),
      ),
    );
  }
}
