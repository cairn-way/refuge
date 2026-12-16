import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/exercises.dart';
import 'package:refuge/core/stats.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/breathing/exercise_session_page.dart';
import 'package:refuge/features/breathing/sounds_section.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class BreathingTab extends ConsumerWidget {
  const BreathingTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return PageBody(
      children: [
        IntroCard(
          text: l10n.breatheIntro,
          collapsed:
              ref.watch(breathingSessionsProvider).value?.isNotEmpty ?? false,
        ),
        const SizedBox(height: 8),
        for (final exercise in soothingExercises)
          Card.outlined(
            child: ListTile(
              contentPadding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
              title: Text(exercise.name.of(context)),
              subtitle: Text(exercise.summary.of(context)),
              trailing: FilledButton(
                onPressed: () => pushPage<void>(
                  context,
                  ExerciseSessionPage(exercise: exercise),
                ),
                child: Text(l10n.start),
              ),
            ),
          ),
        const SoundsSection(),
        SectionTitle(l10n.breathingHistory),
        AsyncBody(
          value: ref.watch(breathingSessionsProvider),
          builder: _History.new,
        ),
      ],
    );
  }
}

/// Below this, an average change says more about chance than about the
/// exercise.
const _minSessionsForAverage = 3;
const _historyLength = 30;

class _History extends StatelessWidget {
  const _History(this.sessions);

  final List<BreathingSession> sessions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    if (sessions.isEmpty) return Text(l10n.noBreathingYet);
    final recent = [...sessions]..sort((a, b) => b.at.compareTo(a.at));
    final changes = [for (final s in sessions) ?s.change];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (changes.length >= _minSessionsForAverage) ...[
          Row(
            children: [
              Flexible(
                child: Text(
                  l10n.breathingAverage(
                    formatSignedDecimal(context, mean(changes)!),
                    changes.length,
                  ),
                  style: theme.textTheme.bodyLarge,
                ),
              ),
              InfoButton(text: l10n.breathingAverageNote),
            ],
          ),
        ],
        ShortList(
          children: [
            for (final s in recent.take(_historyLength))
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  exerciseById(s.protocol)?.name.of(context) ?? s.protocol,
                ),
                subtitle: Text(formatDateTime(context, s.at)),
                trailing: s.change == null
                    ? null
                    : Text(
                        l10n.stressChange(s.stressBefore!, s.stressAfter!),
                        style: theme.textTheme.titleMedium,
                      ),
              ),
          ],
        ),
      ],
    );
  }
}
