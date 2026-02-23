import 'package:flutter/material.dart';
import 'pdf_report.dart';
import 'package:printing/printing.dart';

class PdfReportScreen extends StatelessWidget {
  const PdfReportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pdfModule = PdfReportModule();
    return Scaffold(
      appBar: AppBar(title: const Text('Reporte PDF')),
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
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF9A8C98), width: 1),
              ),
              child: const Icon(Icons.picture_as_pdf, size: 60, color: Color(0xFF9A8C98)),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                final pdf = pdfModule.generateSampleReport();
                Printing.layoutPdf(onLayout: (format) async => pdf.save());
              },
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Generar y ver PDF'),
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
