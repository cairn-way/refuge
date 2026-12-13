import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refuge/content/sounds.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/sound_player.dart';
import 'package:refuge/ui/ui.dart';

class SoundsSection extends ConsumerWidget {
  const SoundsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(soundControllerProvider);
    final controller = ref.read(soundControllerProvider.notifier);
    final stopAt = state.stopAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(l10n.ambientSounds),
        Text(l10n.soundsIntro, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final sound in ambientSounds)
              FilterChip(
                avatar: Icon(sound.icon, size: 18),
                showCheckmark: false,
                label: Text(sound.name.of(context)),
                selected: state.playing?.id == sound.id,
                onSelected: (_) => controller.toggle(sound, (
                  title: l10n.ambientSounds,
                  text: sound.name.of(context),
                  stopLabel: l10n.finishNow,
                )),
              ),
          ],
        ),
        if (state.playing != null) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.volume_down,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              Expanded(
                child: Slider(
                  value: state.volume,
                  onChanged: controller.setVolume,
                  semanticFormatterCallback: (v) => '${(v * 100).round()} %',
                ),
              ),
              Icon(Icons.volume_up, color: theme.colorScheme.onSurfaceVariant),
            ],
          ),
          const SizedBox(height: 8),
          Text(l10n.soundTimer, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (final minutes in sleepTimers)
                ChoiceChip(
                  label: Text(
                    minutes == null ? l10n.noTimer : l10n.minutes(minutes),
                  ),
                  selected: minutes == null
                      ? stopAt == null
                      : stopAt != null && state.timerMinutes == minutes,
                  onSelected: (_) => controller.setTimer(minutes),
                ),
            ],
          ),
          if (stopAt != null) ...[
            const SizedBox(height: 8),
            Text(
              l10n.stopsAt(
                formatTimeOfDay(context, TimeOfDay.fromDateTime(stopAt)),
              ),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ],
    );
  }
}
