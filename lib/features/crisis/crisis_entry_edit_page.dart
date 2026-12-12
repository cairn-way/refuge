import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refuge/content/crisis.dart';
import 'package:refuge/content/emotions.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/emotions/emotion_chips.dart';
import 'package:refuge/features/emotions/emotion_wheel_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class CrisisEntryEditPage extends ConsumerStatefulWidget {
  const CrisisEntryEditPage({super.key, this.entry, this.day});

  final CrisisEntry? entry;
  final DateTime? day;

  @override
  ConsumerState<CrisisEntryEditPage> createState() =>
      _CrisisEntryEditPageState();
}

class _CrisisEntryEditPageState extends ConsumerState<CrisisEntryEditPage> {
  late var _at = widget.entry?.at ?? _initialTime();

  DateTime _initialTime() {
    final now = DateTime.now();
    final day = widget.day;
    if (day == null || DateUtils.isSameDay(day, now)) return now;
    return DateTime(day.year, day.month, day.day, 12);
  }

  late CrisisKind? _kind = widget.entry?.kind;
  late final _triggers = {...?widget.entry?.triggers};
  late int? _sensoryLoad = widget.entry?.sensoryLoad;
  late int? _fatigue = widget.entry?.fatigue;
  late var _feelings = EmotionSelection(
    emotions: widget.entry?.emotions ?? const [],
    signals: widget.entry?.bodySignals ?? const [],
  );
  late final _situation = TextEditingController(text: widget.entry?.situation);
  late final _warningSigns = TextEditingController(
    text: widget.entry?.warningSigns,
  );
  late final _helped = TextEditingController(text: widget.entry?.helped);
  late final _madeWorse = TextEditingController(text: widget.entry?.madeWorse);

  List<TextEditingController> get _controllers => [
    _situation,
    _warningSigns,
    _helped,
    _madeWorse,
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _at,
      firstDate: today.subtract(const Duration(days: 365)),
      lastDate: today,
    );
    if (picked == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_at),
    );
    setState(
      () => _at = DateTime(
        picked.year,
        picked.month,
        picked.day,
        time?.hour ?? _at.hour,
        time?.minute ?? _at.minute,
      ),
    );
  }

  Future<void> _save() => ref
      .read(crisisEntriesProvider.notifier)
      .save(
        CrisisEntry(
          id: widget.entry?.id ?? newId(),
          at: _at,
          kind: _kind ?? CrisisKind.unsure,
          triggers: [
            for (final t in crisisTriggers.keys)
              if (_triggers.contains(t)) t,
          ],
          sensoryLoad: _sensoryLoad,
          fatigue: _fatigue,
          situation: _situation.text.trim(),
          warningSigns: _warningSigns.text.trim(),
          helped: _helped.text.trim(),
          madeWorse: _madeWorse.text.trim(),
          emotions: _feelings.emotions,
          bodySignals: _feelings.signals,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final entry = widget.entry;
    return EditorScaffold(
      title: l10n.crisisEntry,
      values: () => [
        _at,
        _kind,
        for (final t in crisisTriggers.keys) _triggers.contains(t),
        _sensoryLoad,
        _fatigue,
        _feelings.emotions.join(' '),
        _feelings.signals.join(' '),
        for (final c in _controllers) c.text.trim(),
      ],
      onSave: _save,
      onDelete: entry == null
          ? null
          : () => ref.read(crisisEntriesProvider.notifier).remove(entry.id),
      deleteQuestion: l10n.deleteCrisisQuestion,
      children: [
        Text(l10n.crisisEntryHint, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.schedule),
            label: Text(formatDateTime(context, _at)),
          ),
        ),
        FormStep(l10n.whatKind),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final MapEntry(:key, :value) in crisisKinds.entries)
              ChoiceChip(
                label: Text(value.of(context)),
                selected: _kind == key,
                onSelected: (_) => setState(() => _kind = key),
              ),
          ],
        ),
        FormStep(l10n.whatCameBefore),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final MapEntry(:key, :value) in crisisTriggers.entries)
              FilterChip(
                label: Text(value.of(context)),
                selected: _triggers.contains(key),
                onSelected: (on) => setState(
                  () => on ? _triggers.add(key) : _triggers.remove(key),
                ),
              ),
          ],
        ),
        FormStep(l10n.whatYouFelt),
        if (!_feelings.isEmpty) ...[
          EmotionChips(ids: [..._feelings.emotions, ..._feelings.signals]),
          const SizedBox(height: 8),
        ],
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: () async {
              final picked = await pickEmotions(context, _feelings);
              if (picked != null) setState(() => _feelings = picked);
            },
            icon: const Icon(Icons.donut_large),
            label: Text(l10n.findWords),
          ),
        ),
        const SizedBox(height: 20),
        ScaleSlider(
          label: l10n.sensoryLoad,
          value: _sensoryLoad,
          onChanged: (v) => setState(() => _sensoryLoad = v),
          lowLabel: l10n.none,
          highLabel: l10n.sensoryLoadHigh,
        ),
        const SizedBox(height: 16),
        ScaleSlider(
          label: l10n.fatigue,
          value: _fatigue,
          onChanged: (v) => setState(() => _fatigue = v),
          lowLabel: l10n.none,
          highLabel: l10n.fatigueHigh,
        ),
        const SizedBox(height: 24),
        NoteField(
          controller: _situation,
          label: l10n.situation,
          hint: l10n.crisisSituationHint,
        ),
        NoteField(
          controller: _warningSigns,
          label: l10n.warningSigns,
          hint: l10n.warningSignsHint,
        ),
        NoteField(
          controller: _helped,
          label: l10n.crisisHelped,
          hint: l10n.crisisHelpedHint,
        ),
        NoteField(
          controller: _madeWorse,
          label: l10n.madeWorse,
          hint: l10n.madeWorseHint,
        ),
      ],
    );
  }
}
