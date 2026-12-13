import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/info/help_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class CompassionEditPage extends ConsumerStatefulWidget {
  const CompassionEditPage({super.key, this.note, this.crisis});

  final CompassionNote? note;

  /// The crisis a new note follows.
  final CrisisEntry? crisis;

  @override
  ConsumerState<CompassionEditPage> createState() => _CompassionEditPageState();
}

class _CompassionEditPageState extends ConsumerState<CompassionEditPage> {
  late final _event = TextEditingController(
    text: widget.note?.event ?? widget.crisis?.situation,
  );
  late final _selfTalk = TextEditingController(text: widget.note?.selfTalk);
  late final _toFriend = TextEditingController(text: widget.note?.toFriend);
  late final _toSelf = TextEditingController(text: widget.note?.toSelf);
  late int? _before = widget.note?.blameBefore;
  late int? _after = widget.note?.blameAfter;

  List<TextEditingController> get _controllers => [
    _event,
    _selfTalk,
    _toFriend,
    _toSelf,
  ];

  String? get _crisisId => widget.note?.crisis ?? widget.crisis?.id;

  bool get _canSave => _controllers.any((c) => c.text.trim().isNotEmpty);

  bool get _worse => switch ((_before, _after)) {
    (final before?, final after?) => after > before,
    _ => false,
  };

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() => ref
      .read(compassionNotesProvider.notifier)
      .save(
        CompassionNote(
          id: widget.note?.id ?? newId(),
          at: widget.note?.at ?? DateTime.now(),
          crisis: _crisisId,
          event: _event.text.trim(),
          selfTalk: _selfTalk.text.trim(),
          toFriend: _toFriend.text.trim(),
          toSelf: _toSelf.text.trim(),
          blameBefore: _before,
          blameAfter: _after,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final note = widget.note;
    final crisisAt = ref
        .watch(crisisEntriesProvider)
        .value
        ?.where((c) => c.id == _crisisId)
        .firstOrNull
        ?.at;
    return ListenableBuilder(
      listenable: Listenable.merge(_controllers),
      builder: (context, _) => EditorScaffold(
        title: l10n.selfCompassion,
        canSave: _canSave,
        values: () => [
          for (final c in _controllers) c.text.trim(),
          _before,
          _after,
        ],
        onSave: _save,
        onDelete: note == null
            ? null
            : () => ref.read(compassionNotesProvider.notifier).remove(note.id),
        deleteQuestion: l10n.deleteCompassionQuestion,
        children: [
          Text(l10n.compassionIntro, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 12),
          ActionCard(
            title: l10n.compassionWarningTitle,
            body: l10n.compassionWarning,
            actions: const [HelpButton()],
          ),
          FormStep(l10n.compassionStepEvent, number: 1),
          if (crisisAt != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                l10n.compassionAfterCrisis(formatDate(context, crisisAt)),
                style: theme.textTheme.bodyMedium,
              ),
            ),
          NoteField(
            controller: _event,
            label: l10n.compassionEvent,
            hint: l10n.compassionEventHint,
          ),
          ScaleSlider(
            label: l10n.blameNow,
            value: _before,
            onChanged: (v) => setState(() => _before = v),
            lowLabel: l10n.blameLow,
            highLabel: l10n.blameHigh,
          ),
          FormStep(l10n.compassionStepSelfTalk, number: 2),
          NoteField(
            controller: _selfTalk,
            label: l10n.compassionSelfTalk,
            hint: l10n.compassionSelfTalkHint,
          ),
          FormStep(
            l10n.compassionStepFriend,
            number: 3,
            hint: l10n.compassionStepFriendHint,
          ),
          NoteField(
            controller: _toFriend,
            label: l10n.compassionToFriend,
            hint: l10n.compassionToFriendHint,
          ),
          if (_crisisId != null)
            Text(l10n.compassionNotAlone, style: theme.textTheme.bodyMedium),
          FormStep(
            l10n.compassionStepSelf,
            number: 4,
            hint: l10n.compassionStepSelfHint,
          ),
          NoteField(
            controller: _toSelf,
            label: l10n.compassionToSelf,
            hint: l10n.compassionToSelfHint,
          ),
          ScaleSlider(
            label: l10n.blameAfter,
            value: _after,
            onChanged: (v) => setState(() => _after = v),
            lowLabel: l10n.blameLow,
            highLabel: l10n.blameHigh,
          ),
          if (_worse) ...[
            const SizedBox(height: 16),
            IntroCard(text: l10n.compassionBackdraft),
          ],
        ],
      ),
    );
  }
}
