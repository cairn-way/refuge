import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refuge/content/emotions.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/emotions/emotion_wheel_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class ThoughtRecordEditPage extends ConsumerStatefulWidget {
  const ThoughtRecordEditPage({super.key, this.record});

  final ThoughtRecord? record;

  @override
  ConsumerState<ThoughtRecordEditPage> createState() =>
      _ThoughtRecordEditPageState();
}

class _ThoughtRecordEditPageState extends ConsumerState<ThoughtRecordEditPage> {
  late final _situation = TextEditingController(text: widget.record?.situation);
  late final _emotion = TextEditingController(text: widget.record?.emotion);
  late final _thought = TextEditingController(
    text: widget.record?.automaticThought,
  );
  late final _for = TextEditingController(text: widget.record?.evidenceFor);
  late final _against = TextEditingController(
    text: widget.record?.evidenceAgainst,
  );
  late final _balanced = TextEditingController(
    text: widget.record?.balancedThought,
  );
  late int? _before = widget.record?.intensityBefore;
  late int? _after = widget.record?.intensityAfter;

  List<TextEditingController> get _controllers => [
    _situation,
    _emotion,
    _thought,
    _for,
    _against,
    _balanced,
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _canSave =>
      _situation.text.trim().isNotEmpty || _thought.text.trim().isNotEmpty;

  Future<void> _save() => ref
      .read(thoughtRecordsProvider.notifier)
      .save(
        ThoughtRecord(
          id: widget.record?.id ?? newId(),
          at: widget.record?.at ?? DateTime.now(),
          situation: _situation.text.trim(),
          emotion: _emotion.text.trim(),
          intensityBefore: _before,
          automaticThought: _thought.text.trim(),
          evidenceFor: _for.text.trim(),
          evidenceAgainst: _against.text.trim(),
          balancedThought: _balanced.text.trim(),
          intensityAfter: _after,
        ),
      );

  Future<void> _addWords() async {
    final picked = await pickEmotions(context);
    if (picked == null || picked.isEmpty || !mounted) return;
    final current = _emotion.text.trim();
    _emotion.text = [
      if (current.isNotEmpty) current,
      for (final id in [...picked.emotions, ...picked.signals])
        emotionLabel(context, id),
    ].join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final record = widget.record;
    return ListenableBuilder(
      listenable: Listenable.merge([_situation, _emotion, _thought]),
      builder: (context, _) => EditorScaffold(
        title: l10n.thoughtRecord,
        canSave: _canSave,
        values: () => [
          for (final c in _controllers) c.text.trim(),
          _before,
          _after,
        ],
        onSave: _save,
        onDelete: record == null
            ? null
            : () => ref.read(thoughtRecordsProvider.notifier).remove(record.id),
        deleteQuestion: l10n.deleteThoughtRecordQuestion,
        children: [
          FormStep(l10n.stepWhatHappened),
          NoteField(
            controller: _situation,
            label: l10n.situation,
            hint: l10n.situationHint,
          ),
          NoteField(
            controller: _emotion,
            label: l10n.emotion,
            hint: l10n.emotionHint,
            maxLines: 1,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Transform.translate(
              offset: const Offset(0, -12),
              child: TextButton.icon(
                onPressed: _addWords,
                icon: const Icon(Icons.donut_large),
                label: Text(l10n.findWords),
              ),
            ),
          ),
          ScaleSlider(
            label: l10n.intensity,
            value: _before,
            onChanged: (v) => setState(() => _before = v),
            lowLabel: l10n.none,
            highLabel: l10n.intensityHigh,
          ),
          const SizedBox(height: 20),
          NoteField(
            controller: _thought,
            label: l10n.automaticThought,
            hint: l10n.automaticThoughtHint,
          ),
          FormStep(l10n.stepExamine),
          NoteField(
            controller: _for,
            label: l10n.evidenceFor,
            hint: l10n.evidenceForHint,
          ),
          NoteField(
            controller: _against,
            label: l10n.evidenceAgainst,
            hint: l10n.evidenceAgainstHint,
          ),
          NoteField(
            controller: _balanced,
            label: l10n.balancedThought,
            hint: l10n.balancedThoughtHint,
          ),
          ScaleSlider(
            label: l10n.intensityNow,
            value: _after,
            onChanged: (v) => setState(() => _after = v),
            lowLabel: l10n.none,
            highLabel: l10n.intensityHigh,
          ),
        ],
      ),
    );
  }
}
