import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  SettingsScreenState createState() => SettingsScreenState();
}

class SettingsScreenState extends State<SettingsScreen> {
  final FlutterTts flutterTts = FlutterTts();
  double _speechRate = 0.5;
  bool _criticalMode = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _speechRate = prefs.getDouble('speech_rate') ?? 0.5;
      _criticalMode = prefs.getBool('critical_mode') ?? false;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('speech_rate', _speechRate);
    await prefs.setBool('critical_mode', _criticalMode);
  }

  void _testVoice() {
    flutterTts.setSpeechRate(_speechRate);
    flutterTts.speak("Esta é uma voz de teste.");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'Configurações',
          style: TextStyle(color: Colors.white, fontSize: 24.0),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ajustar velocidade da fala',
              style: TextStyle(color: Colors.white, fontSize: 24.0),
            ),
            Slider(
              value: _speechRate,
              onChanged: (newRate) {
                setState(() {
                  _speechRate = newRate;
                });
                _saveSettings();
              },
              min: 0.0,
              max: 1.0,
              divisions: 4,
              label: _speechRate.toStringAsFixed(1),
              activeColor: const Color(0xFF6366F1),
              inactiveColor: Colors.grey,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 80,
              child: ElevatedButton(
                onPressed: _testVoice,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                ),
                child: const Text(
                  'Testar voz',
                  style: TextStyle(fontSize: 24.0, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text(
                'Modo crítico apenas',
                style: TextStyle(color: Colors.white, fontSize: 24.0),
              ),
              value: _criticalMode,
              onChanged: (newValue) {
                setState(() {
                  _criticalMode = newValue;
                });
                _saveSettings();
              },
              activeTrackColor: const Color(0xFF6366F1),
            ),
          ],
        ),
      ),
    );
  }
}
