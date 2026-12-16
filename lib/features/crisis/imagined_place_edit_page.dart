import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/info/help_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class ImaginedPlaceEditPage extends ConsumerStatefulWidget {
  const ImaginedPlaceEditPage({super.key, required this.place});

  final ImaginedPlace place;

  @override
  ConsumerState<ImaginedPlaceEditPage> createState() =>
      _ImaginedPlaceEditPageState();
}

class _ImaginedPlaceEditPageState extends ConsumerState<ImaginedPlaceEditPage> {
  late final _name = TextEditingController(text: widget.place.name);
  late final _sight = TextEditingController(text: widget.place.sight);
  late final _sound = TextEditingController(text: widget.place.sound);
  late final _touch = TextEditingController(text: widget.place.touch);
  late final _smell = TextEditingController(text: widget.place.smell);

  List<TextEditingController> get _controllers => [
    _name,
    _sight,
    _sound,
    _touch,
    _smell,
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() => ref
      .read(imaginedPlaceProvider.notifier)
      .save(
        ImaginedPlace(
          name: _name.text.trim(),
          sight: _sight.text.trim(),
          sound: _sound.text.trim(),
          touch: _touch.text.trim(),
          smell: _smell.text.trim(),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return EditorScaffold(
      title: l10n.imaginedPlace,
      values: () => [for (final c in _controllers) c.text.trim()],
      onSave: _save,
      children: [
        Text(l10n.placeEditIntro),
        const SizedBox(height: 12),
        ActionCard(
          title: l10n.placeWarningTitle,
          body: l10n.placeWarning,
          actions: const [HelpButton()],
        ),
        const SizedBox(height: 20),
        NoteField(
          controller: _name,
          label: l10n.placeName,
          hint: l10n.placeNameHint,
          maxLines: 1,
        ),
        NoteField(
          controller: _sight,
          label: l10n.placeSight,
          hint: l10n.placeSightHint,
        ),
        NoteField(
          controller: _sound,
          label: l10n.placeSound,
          hint: l10n.placeSoundHint,
        ),
        NoteField(
          controller: _touch,
          label: l10n.placeTouch,
          hint: l10n.placeTouchHint,
        ),
        NoteField(
          controller: _smell,
          label: l10n.placeSmell,
          hint: l10n.placeSmellHint,
        ),
      ],
    );
  }
}
