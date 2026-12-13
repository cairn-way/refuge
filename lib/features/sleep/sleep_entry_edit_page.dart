import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/sleep/sleep_choices.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class SleepEntryEditPage extends ConsumerStatefulWidget {
  const SleepEntryEditPage({super.key, this.entry, this.previous});

  final SleepEntry? entry;
  final SleepEntry? previous;

  @override
  ConsumerState<SleepEntryEditPage> createState() => _SleepEntryEditPageState();
}

const _defaultBedTime = 23 * 60;
const _defaultWakeTime = 7 * 60;

class _SleepEntryEditPageState extends ConsumerState<SleepEntryEditPage> {
  late SleepEntry? _entry = widget.entry ?? _existing(DateTime.now());
  late var _night = _entry?.night ?? DateUtils.dateOnly(DateTime.now());
  late var _bed =
      _entry?.bedTime ?? widget.previous?.bedTime ?? _defaultBedTime;
  late var _wake =
      _entry?.wakeTime ?? widget.previous?.wakeTime ?? _defaultWakeTime;
  late int? _latency = _entry?.latency;
  late int? _awakenings = _entry?.awakenings;
  late int? _quality = _entry?.quality;

  bool get _canSave =>
      _latency != null && _awakenings != null && _quality != null;

  SleepEntry? _existing(DateTime night) => ref
      .read(sleepEntriesProvider)
      .value
      ?.where((e) => e.id == dayKey(night))
      .firstOrNull;

  /// A night can only be logged once: picking one that is already logged
  /// opens that entry instead of overwriting it on save.
  void _load(SleepEntry entry) {
    _entry = entry;
    _night = entry.night;
    _bed = entry.bedTime;
    _wake = entry.wakeTime;
    _latency = entry.latency;
    _awakenings = entry.awakenings;
    _quality = entry.quality;
  }

  Future<void> _pickTime(int current, ValueChanged<int> set) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (picked != null) setState(() => set(picked.hour * 60 + picked.minute));
  }

  Future<void> _pickNight() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _night,
      firstDate: today.subtract(const Duration(days: 365)),
      lastDate: today,
    );
    if (picked == null) return;
    final existing = _existing(picked);
    setState(() {
      if (existing != null && existing.id != _entry?.id) {
        _load(existing);
      } else {
        _night = picked;
      }
    });
  }

  Future<void> _save() async {
    final notifier = ref.read(sleepEntriesProvider.notifier);
    final old = _entry;
    if (old != null && old.id != dayKey(_night)) await notifier.remove(old.id);
    await notifier.save(
      _draft(latency: _latency!, awakenings: _awakenings!, quality: _quality!),
    );
  }

  SleepEntry _draft({int latency = 0, int awakenings = 0, int quality = 0}) =>
      SleepEntry(
        night: _night,
        bedTime: _bed,
        wakeTime: _wake,
        latency: latency,
        awakenings: awakenings,
        quality: quality,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final entry = _entry;
    return EditorScaffold(
      // A night loaded from the log is not an unsaved change.
      key: ValueKey(entry?.id),
      title: l10n.logNight,
      canSave: _canSave,
      values: () => [_night, _bed, _wake, _latency, _awakenings, _quality],
      onSave: _save,
      onDelete: entry == null
          ? null
          : () => ref.read(sleepEntriesProvider.notifier).remove(entry.id),
      deleteQuestion: l10n.deleteSleepQuestion,
      children: [
        Text(l10n.sleepEntryHint, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: _pickNight,
            icon: const Icon(Icons.event),
            label: Text(l10n.nightEndingOn(formatDate(context, _night))),
          ),
        ),
        FormStep(l10n.bedAndWake),
        Row(
          children: [
            Expanded(
              child: _TimeButton(
                label: l10n.wentToBed,
                value: formatMinutesOfDay(context, _bed),
                onTap: () => _pickTime(_bed, (v) => _bed = v),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _TimeButton(
                label: l10n.gotUp,
                value: formatMinutesOfDay(context, _wake),
                onTap: () => _pickTime(_wake, (v) => _wake = v),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.timeInBed(formatDuration(_draft().minutesInBed)),
          style: theme.textTheme.bodySmall,
        ),
        FormStep(l10n.timeToFallAsleep),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final m in latencyChoices)
              ChoiceChip(
                label: Text(latencyLabel(l10n, m)),
                selected: _latency == m,
                onSelected: (_) => setState(() => _latency = m),
              ),
          ],
        ),
        FormStep(l10n.nightAwakenings),
        Wrap(
          spacing: 8,
          children: [
            for (final n in awakeningChoices)
              ChoiceChip(
                label: Text(awakeningLabel(l10n, n)),
                selected: _awakenings == n,
                onSelected: (_) => setState(() => _awakenings = n),
              ),
          ],
        ),
        const SizedBox(height: 16),
        ScaleSlider(
          label: l10n.sleepQuality,
          value: _quality,
          onChanged: (v) => setState(() => _quality = v),
          lowLabel: l10n.sleepQualityLow,
          highLabel: l10n.sleepQualityHigh,
        ),
      ],
    );
  }
}

class _TimeButton extends StatelessWidget {
  const _TimeButton({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
      child: Column(
        children: [
          Text(label, style: theme.textTheme.bodySmall),
          Text(value, style: theme.textTheme.headlineSmall),
        ],
      ),
    );
  }
}
