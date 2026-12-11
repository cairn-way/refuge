import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/emotions.dart';
import 'package:refuge/features/emotions/emotion_chips.dart';
import 'package:refuge/features/emotions/emotion_wheel.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

Future<EmotionSelection?> pickEmotions(
  BuildContext context, [
  EmotionSelection initial = const EmotionSelection(),
]) => pushPage(context, EmotionWheelPage(initial: initial));

class EmotionWheelPage extends StatefulWidget {
  const EmotionWheelPage({super.key, this.initial = const EmotionSelection()});

  final EmotionSelection initial;

  @override
  State<EmotionWheelPage> createState() => _EmotionWheelPageState();
}

class _EmotionWheelPageState extends State<EmotionWheelPage> {
  CoreEmotion? _core;
  late final _emotions = [...widget.initial.emotions];
  late final _signals = {...widget.initial.signals};

  void _toggle(String id) => setState(
    () => _emotions.contains(id) ? _emotions.remove(id) : _emotions.add(id),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final core = _core;
    return PopScope(
      canPop: core == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _core = null);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.findWords)),
        bottomNavigationBar: BottomAction(
          label: l10n.done,
          icon: Icons.check,
          onPressed: () => Navigator.of(context).pop(
            EmotionSelection(
              emotions: _emotions,
              signals: [
                for (final s in bodySignals.keys)
                  if (_signals.contains(s)) s,
              ],
            ),
          ),
        ),
        body: PageBody(
          children: [
            Text(
              core == null ? l10n.wheelPickFamily : l10n.wheelPickWord,
              style: theme.textTheme.bodyLarge,
            ),
            SizedBox(
              height: 48,
              child: core == null
                  ? null
                  : Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () => setState(() => _core = null),
                        icon: const Icon(Icons.arrow_back),
                        label: Text(l10n.allEmotions),
                      ),
                    ),
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 380),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: core == null
                      ? EmotionWheel(
                          sectors: [
                            for (final c in coreEmotions)
                              WheelSector(
                                label: c.name.of(context),
                                color: c.color,
                                selected:
                                    _emotions.contains(c.id) ||
                                    c.nuances.keys.any(_emotions.contains),
                                onTap: () => setState(() => _core = c),
                              ),
                          ],
                        )
                      : EmotionWheel(
                          center: WheelSector(
                            label: core.name.of(context),
                            color: core.color,
                            selected: _emotions.contains(core.id),
                            onTap: () => _toggle(core.id),
                          ),
                          sectors: [
                            for (final MapEntry(:key, :value)
                                in core.nuances.entries)
                              WheelSector(
                                label: value.of(context),
                                color: core.color,
                                selected: _emotions.contains(key),
                                onTap: () => _toggle(key),
                              ),
                          ],
                        ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_emotions.isNotEmpty)
              EmotionChips(ids: _emotions, onDeleted: _toggle),
            SectionTitle(l10n.noWordBody),
            Text(l10n.noWordBodyHint, style: theme.textTheme.bodySmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final MapEntry(:key, :value) in bodySignals.entries)
                  FilterChip(
                    label: Text(value.of(context)),
                    selected: _signals.contains(key),
                    onSelected: (on) => setState(
                      () => on ? _signals.add(key) : _signals.remove(key),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
