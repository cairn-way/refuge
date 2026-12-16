import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/crisis/imagined_place_edit_page.dart';
import 'package:refuge/features/self_messages/self_messages_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class CrisisPlanEditPage extends ConsumerStatefulWidget {
  const CrisisPlanEditPage({super.key, required this.plan});

  final CrisisPlan plan;

  @override
  ConsumerState<CrisisPlanEditPage> createState() => _CrisisPlanEditPageState();
}

class _CrisisPlanEditPageState extends ConsumerState<CrisisPlanEditPage> {
  late final _warningSigns = TextEditingController(
    text: widget.plan.warningSigns,
  );
  late final _whatHelps = TextEditingController(text: widget.plan.whatHelps);
  late final _askOthers = TextEditingController(text: widget.plan.askOthers);
  late final _safePlace = TextEditingController(text: widget.plan.safePlace);
  late final _contactName = TextEditingController(
    text: widget.plan.contactName,
  );
  late final _contactPhone = TextEditingController(
    text: widget.plan.contactPhone,
  );
  late final _message = TextEditingController(
    text: widget.plan.messageForOthers,
  );

  List<TextEditingController> get _controllers => [
    _warningSigns,
    _whatHelps,
    _askOthers,
    _safePlace,
    _contactName,
    _contactPhone,
    _message,
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() => ref
      .read(crisisPlanProvider.notifier)
      .save(
        CrisisPlan(
          warningSigns: _warningSigns.text.trim(),
          whatHelps: _whatHelps.text.trim(),
          askOthers: _askOthers.text.trim(),
          safePlace: _safePlace.text.trim(),
          contactName: _contactName.text.trim(),
          contactPhone: _contactPhone.text.trim(),
          messageForOthers: _message.text.trim(),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final place = ref.watch(imaginedPlaceProvider).value;
    Widget link(String label, IconData icon, Widget page) => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: OutlinedButton.icon(
          onPressed: () => pushPage<void>(context, page),
          icon: Icon(icon),
          label: Text(label),
        ),
      ),
    );
    return EditorScaffold(
      title: l10n.crisisPlan,
      values: () => [for (final c in _controllers) c.text.trim()],
      onSave: _save,
      children: [
        Text(l10n.planEditIntro),
        const SizedBox(height: 20),
        NoteField(
          controller: _whatHelps,
          label: l10n.planDoNow,
          hint: l10n.planDoNowHint,
          maxLines: 5,
        ),
        link(
          l10n.selfMessages,
          Icons.record_voice_over_outlined,
          const SelfMessagesPage(),
        ),
        NoteField(
          controller: _safePlace,
          label: l10n.planGoTo,
          hint: l10n.planGoToHint,
          maxLines: 2,
        ),
        if (place != null)
          link(
            l10n.imaginedPlace,
            Icons.landscape_outlined,
            ImaginedPlaceEditPage(place: place),
          ),
        NoteField(
          controller: _warningSigns,
          label: l10n.planSigns,
          hint: l10n.planSignsHint,
          maxLines: 5,
        ),
        NoteField(
          controller: _askOthers,
          label: l10n.planAskOthers,
          hint: l10n.planAskOthersHint,
          maxLines: 5,
        ),
        NoteField(
          controller: _message,
          label: l10n.planMessage,
          hint: l10n.planMessageHint,
          maxLines: 5,
        ),
        NoteField(
          controller: _contactName,
          label: l10n.planContactName,
          hint: l10n.planContactNameHint,
          maxLines: 1,
        ),
        NoteField(
          controller: _contactPhone,
          label: l10n.planContactPhone,
          hint: l10n.planContactPhoneHint,
          maxLines: 1,
          keyboardType: TextInputType.phone,
        ),
      ],
    );
  }
}
