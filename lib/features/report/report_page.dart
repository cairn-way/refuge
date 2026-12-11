import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/report/report_pdf.dart';
import 'package:refuge/features/report/report_summary.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

const reportPeriods = [1, 3, 6, 12];

class ReportPage extends ConsumerStatefulWidget {
  const ReportPage({super.key});

  @override
  ConsumerState<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends ConsumerState<ReportPage> {
  var _months = 3;
  var _notes = false;
  var _busy = false;

  Future<(Uint8List, String)> _build() async {
    final l10n = AppLocalizations.of(context);
    final to = DateTime.now();
    final from = DateTime(to.year, to.month - _months, to.day);
    final data = ReportData(
      results: await ref.read(questionnaireResultsProvider.future),
      crises: await ref.read(crisisEntriesProvider.future),
      dayChecks: await ref.read(dayChecksProvider.future),
      sleep: await ref.read(sleepEntriesProvider.future),
      activities: await ref.read(activitiesProvider.future),
    );
    final bytes = await buildReport(
      summary: ReportSummary.compute(data, from: from, to: to),
      l10n: l10n,
      includeNotes: _notes,
      regular: pw.Font.ttf(
        await rootBundle.load('assets/fonts/Roboto-Regular.ttf'),
      ),
      bold: pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Bold.ttf')),
    );
    return (bytes, 'refuge-${dayKey(to)}.pdf');
  }

  Future<void> _run(Future<void> Function(Uint8List, String) action) async {
    setState(() => _busy = true);
    try {
      final (bytes, name) = await _build();
      await action(bytes, name);
    } catch (error) {
      if (mounted) showError(context, error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportTitle)),
      body: PageBody(
        children: [
          IntroCard(text: l10n.reportIntro),
          SectionTitle(l10n.reportPeriodTitle),
          Wrap(
            spacing: 8,
            children: [
              for (final m in reportPeriods)
                ChoiceChip(
                  label: Text(l10n.lastMonths(m)),
                  selected: _months == m,
                  onSelected: (_) => setState(() => _months = m),
                ),
            ],
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.reportIncludeNotes),
            subtitle: Text(l10n.reportIncludeNotesHint),
            value: _notes,
            onChanged: (v) => setState(() => _notes = v),
          ),
          const SizedBox(height: 8),
          Text(l10n.reportPrivacy, style: theme.textTheme.bodySmall),
          const SizedBox(height: 16),
          if (_busy) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: 16),
          ],
          // In a browser both buttons would just download the file.
          if (!kIsWeb) ...[
            FilledButton.icon(
              onPressed: _busy
                  ? null
                  : () => _run(
                      (bytes, name) =>
                          Printing.sharePdf(bytes: bytes, filename: name),
                    ),
              icon: const Icon(Icons.share),
              label: Text(l10n.reportShare),
            ),
            const SizedBox(height: 8),
          ],
          OutlinedButton.icon(
            onPressed: _busy
                ? null
                : () => _run(
                    (bytes, name) => FilePicker.saveFile(
                      fileName: name,
                      bytes: bytes,
                      mimeType: 'application/pdf',
                    ),
                  ),
            icon: const Icon(Icons.save_alt),
            label: Text(l10n.reportSave),
          ),
        ],
      ),
    );
  }
}
