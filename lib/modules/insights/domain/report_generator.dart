
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../cycle_core/cycle_core.dart';
import '../../symptom_mood/symptom_mood.dart';

/// Service to generate PDF and CSV reports (IR-07, IR-08, workflow §4.2)
class ReportGenerator {
  /// Generates a PDF report and immediately opens the system share sheet.
  Future<void> generateAndSharePdf({
    required DateTime from,
    required DateTime to,
    required List<CycleEntry> cycles,
    required List<DailyLog> logs,
    required bool includePeriods,
    required bool includeSymptoms,
    required bool includeMood,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) {
          return [
            _buildHeader(from, to),
            pw.SizedBox(height: 24),
            _buildDisclaimer(),
            pw.SizedBox(height: 24),
            if (includePeriods) ...[
              _buildSectionTitle('Period Summary'),
              _buildPeriodTable(cycles),
              pw.SizedBox(height: 24),
            ],
            if (includeSymptoms) ...[
              _buildSectionTitle('Symptom Log'),
              _buildSymptomTable(logs),
              pw.SizedBox(height: 24),
            ],
            if (includeMood) ...[
              _buildSectionTitle('Mood Log'),
              _buildMoodTable(logs),
            ],
          ];
        },
      ),
    );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'florael_report_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
  }

  /// Generates a CSV string containing raw log data (IR-08).
  String generateCsv(List<DailyLog> logs) {
    final sb = StringBuffer();
    // CSV Header
    sb.writeln('Date,Flow,Symptoms,Mood,Energy,Sleep');
    
    for (final log in logs) {
      final date = '${log.date.year}-${log.date.month.toString().padLeft(2, '0')}-${log.date.day.toString().padLeft(2, '0')}';
      final flow = log.flowLevel ?? '';
      // Escape symptoms if they contain commas
      final symptoms = log.symptoms.isNotEmpty ? '"${log.symptoms.join(', ')}"' : '';
      final mood = log.mood ?? '';
      final energy = log.energy ?? '';
      final sleep = log.sleepHours?.toString() ?? '';
      
      sb.writeln('$date,$flow,$symptoms,$mood,$energy,$sleep');
    }
    
    return sb.toString();
  }

  pw.Widget _buildHeader(DateTime from, DateTime to) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('Florael Health Report',
            style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 8),
        pw.Text(
          'Date Range: ${_formatDate(from)} - ${_formatDate(to)}',
          style: const pw.TextStyle(fontSize: 14, color: PdfColors.grey700),
        ),
      ],
    );
  }

  pw.Widget _buildDisclaimer() {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey200,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
      ),
      child: pw.Text(
        'Disclaimer: This report is generated from self-reported data and is not a medical diagnosis. '
        'Please consult a healthcare professional for medical advice.',
        style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey800),
      ),
    );
  }

  pw.Widget _buildSectionTitle(String title) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 12),
      child: pw.Text(
        title,
        style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
      ),
    );
  }

  pw.Widget _buildPeriodTable(List<CycleEntry> cycles) {
    if (cycles.isEmpty) {
      return pw.Text('No period data recorded in this range.');
    }

    final headers = ['Start Date', 'End Date', 'Length'];
    final data = cycles.map((c) {
      final length = c.endDate != null ? '${c.endDate!.difference(c.startDate).inDays + 1} days' : 'Ongoing';
      return [
        _formatDate(c.startDate),
        c.endDate != null ? _formatDate(c.endDate!) : '-',
        length,
      ];
    }).toList();

    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: data,
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      rowDecoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5))),
      cellAlignment: pw.Alignment.centerLeft,
    );
  }

  pw.Widget _buildSymptomTable(List<DailyLog> logs) {
    final symptomLogs = logs.where((l) => l.symptoms.isNotEmpty).toList();
    if (symptomLogs.isEmpty) {
      return pw.Text('No symptoms recorded in this range.');
    }

    final headers = ['Date', 'Symptoms'];
    final data = symptomLogs.map((l) => [
      _formatDate(l.date),
      l.symptoms.join(', '),
    ]).toList();

    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: data,
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      rowDecoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5))),
      cellAlignment: pw.Alignment.centerLeft,
    );
  }

  pw.Widget _buildMoodTable(List<DailyLog> logs) {
    final moodLogs = logs.where((l) => l.mood != null).toList();
    if (moodLogs.isEmpty) {
      return pw.Text('No mood data recorded in this range.');
    }

    final headers = ['Date', 'Mood'];
    final data = moodLogs.map((l) => [
      _formatDate(l.date),
      l.mood ?? '',
    ]).toList();

    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: data,
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      rowDecoration: const pw.BoxDecoration(border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5))),
      cellAlignment: pw.Alignment.centerLeft,
    );
  }

  String _formatDate(DateTime d) {
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }
}
