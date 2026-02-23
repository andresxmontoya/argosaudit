import 'package:flutter/material.dart';
import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'capture_image.dart';

class CaptureImageScreen extends StatefulWidget {
  const CaptureImageScreen({Key? key}) : super(key: key);

  @override
  State<CaptureImageScreen> createState() => _CaptureImageScreenState();
}

class _CaptureImageScreenState extends State<CaptureImageScreen> {
  String? _imagePath;
  final _module = CaptureImageModule();

  Future<void> _capture() async {
    final file = await _module.captureImage();
    setState(() {
      _imagePath = file?.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Captura de Imagen')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (_imagePath != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: kIsWeb
                    ? Image.network(
                        _imagePath!,
                        width: 220,
                        height: 220,
                        fit: BoxFit.cover,
                      )
                    : Image.file(
                        File(_imagePath!),
                        width: 220,
                        height: 220,
                        fit: BoxFit.cover,
                      ),
              )
            else
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF9A8C98), width: 1),
                ),
                child: const Icon(Icons.camera_alt, size: 60, color: Color(0xFF9A8C98)),
              ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _capture,
              icon: const Icon(Icons.camera),
              label: const Text('Capturar Imagen'),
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
