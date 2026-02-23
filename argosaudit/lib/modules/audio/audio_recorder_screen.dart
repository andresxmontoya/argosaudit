import 'package:flutter/material.dart';
// TODO: Implement audio recording logic and UI

class AudioRecorderScreen extends StatelessWidget {
  const AudioRecorderScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grabación de Audio')),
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
              child: const Icon(Icons.mic, size: 60, color: Color(0xFF9A8C98)),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.fiber_manual_record),
              label: const Text('Grabar Audio'),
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
