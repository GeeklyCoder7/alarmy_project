import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AlarmSettings extends StatefulWidget {
  const AlarmSettings({super.key});
  @override
  State<AlarmSettings> createState() => _AlarmSettingsState();
}

class _AlarmSettingsState extends State<AlarmSettings> {
  final List<String> alarmSounds = [
    'alarm1.mp3',
    'alarm2.mp3',
    'alarm3.mp3',
  ];

  String? selectedSound;
  double volume = 1.0;
  late AudioPlayer audioPlayer;

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedSound = prefs.getString('selectedSound') ?? alarmSounds[0];
      volume = prefs.getDouble('volume') ?? 1.0;
    });
  }

  Future<void> _savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    if (selectedSound != null) {
      await prefs.setString('selectedSound', selectedSound!);
    }
    await prefs.setDouble('volume', volume);
  }

  Future<void> _previewSound() async {
    if (selectedSound == null) return;
    await audioPlayer.stop();
    await audioPlayer.setAsset('assets/sounds/$selectedSound');
    audioPlayer.setVolume(volume);
    audioPlayer.play();
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alarm Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Select Alarm Sound:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ...alarmSounds.map((sound) => RadioListTile<String>(
              title: Text(sound),
              value: sound,
              groupValue: selectedSound,
              onChanged: (value) {
                setState(() {
                  selectedSound = value;
                });
                _savePreferences();
              },
            )),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Set Volume:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Slider(
              min: 0,
              max: 1,
              divisions: 10,
              label: '${(volume * 100).round()}%',
              value: volume,
              onChanged: (value) {
                setState(() {
                  volume = value;
                });
                _savePreferences();
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _previewSound,
              child: const Text('Preview Sound'),
            ),
          ],
        ),
      ),
    );
  }
}
