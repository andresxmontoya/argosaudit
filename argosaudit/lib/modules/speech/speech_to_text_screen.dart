import 'package:flutter/material.dart';
import 'speech_to_text.dart';

class SpeechToTextScreen extends StatefulWidget {
  const SpeechToTextScreen({Key? key}) : super(key: key);

  @override
  State<SpeechToTextScreen> createState() => _SpeechToTextScreenState();
}

class _SpeechToTextScreenState extends State<SpeechToTextScreen> {
  final _module = SpeechToTextModule();
  String _text = '';
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _module.initSpeech();
  }

  void _start() {
    setState(() => _isListening = true);
    _module.startListening((result) {
      setState(() => _text = result);
    });
  }

  void _stop() {
    setState(() => _isListening = false);
    _module.stopListening();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transcripción de Audio')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(60),
                border: Border.all(color: const Color(0xFF9A8C98), width: 1),
              ),
              child: Icon(_isListening ? Icons.hearing : Icons.mic_none, size: 60, color: const Color(0xFF9A8C98)),
            ),
            const SizedBox(height: 32),
            Text(
              _text.isEmpty ? 'Pulsa para transcribir' : _text,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            _isListening
                ? ElevatedButton.icon(
                    onPressed: _stop,
                    icon: const Icon(Icons.stop),
                    label: const Text('Detener'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                  )
                : ElevatedButton.icon(
                    onPressed: _start,
                    icon: const Icon(Icons.mic),
                    label: const Text('Iniciar'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
