import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  XFile? _image;
  final ImagePicker _picker = ImagePicker();
  stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  String _transcription = '';
  pw.Document? _pdf;

  Future<void> _captureImage() async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    setState(() {
      _image = image;
    });
  }

  Future<void> _startAudio() async {
    bool available = await _speech.initialize();
    if (available) {
      setState(() => _isListening = true);
      _speech.listen(onResult: (result) {
        setState(() {
          _transcription = result.recognizedWords;
        });
      });
    }
  }

  void _stopAudio() {
    setState(() => _isListening = false);
    _speech.stop();
  }

  void _generatePdf() {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Column(
          children: [
            pw.Text('Reporte de Auditoría', style: pw.TextStyle(fontSize: 24)),
            if (_image != null)
              pw.Text('Imagen capturada: ${_image!.name}'),
            pw.SizedBox(height: 16),
            pw.Text('Transcripción de audio:'),
            pw.Text(_transcription),
          ],
        ),
      ),
    );
    setState(() {
      _pdf = pdf;
    });
  }

  Future<void> _sendPdf() async {
    if (_pdf == null) return;
    await Printing.sharePdf(
      bytes: await _pdf!.save(),
      filename: 'reporte_auditoria.pdf',
      subject: 'Reporte Auditoría',
      body: 'Adjunto reporte de auditoría.',
      emails: ['auditoriaplantaargos@gmail.com'],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auditoría Argos')), 
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _captureImage,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Tomar Foto'),
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              ),
              const SizedBox(height: 16),
              if (_image != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(_image!.path, width: 220, height: 220, fit: BoxFit.cover),
                ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _isListening ? _stopAudio : _startAudio,
                icon: Icon(_isListening ? Icons.stop : Icons.mic),
                label: Text(_isListening ? 'Detener Audio' : 'Generar Audio'),
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              ),
              const SizedBox(height: 16),
              if (_transcription.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF9A8C98)),
                  ),
                  child: Text(_transcription, style: const TextStyle(fontSize: 16)),
                ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _generatePdf,
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text('Reporte en PDF'),
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _sendPdf,
                icon: const Icon(Icons.send),
                label: const Text('Enviar al correo'),
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
