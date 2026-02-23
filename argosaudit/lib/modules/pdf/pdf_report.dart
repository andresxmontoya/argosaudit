import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfReportModule {
  pw.Document generateSampleReport() {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Center(
          child: pw.Text('Reporte de ejemplo'),
        ),
      ),
    );
    return pdf;
  }
}
