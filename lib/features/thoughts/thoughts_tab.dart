import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/compassion/compassion_section.dart';
import 'package:refuge/features/exposure/exposure_section.dart';
import 'package:refuge/features/problems/problem_edit_page.dart';
import 'package:refuge/features/thoughts/thought_record_edit_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

class ThoughtsTab extends ConsumerWidget {
  const ThoughtsTab({super.key});

  void _open(BuildContext context, [ThoughtRecord? record]) =>
      pushPage<void>(context, ThoughtRecordEditPage(record: record));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () => _open(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.newThoughtRecord),
      ),
      body: PageBody(
        bottomPadding: fabClearance,
        children: [
          IntroCard(
            text: l10n.thoughtsIntro,
            collapsed:
                ref.watch(thoughtRecordsProvider).value?.isNotEmpty ?? false,
          ),
          const SizedBox(height: 8),
          ActionCard(
            outlined: true,
            title: l10n.problemSolving,
            body: l10n.problemCardHint,
            actions: [
              OutlinedButton.icon(
                onPressed: () =>
                    pushPage<void>(context, const ProblemEditPage()),
                icon: const Icon(Icons.lightbulb_outline),
                label: Text(l10n.solveProblem),
              ),
            ],
          ),
          AsyncBody(
            value: ref.watch(problemRecordsProvider),
            builder: (records) {
              if (records.isEmpty) return const SizedBox.shrink();
              final sorted = [...records]..sort((a, b) => b.at.compareTo(a.at));
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionTitle(l10n.problems),
                  ShortList(
                    children: [
                      for (final r in sorted)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.lightbulb_outline),
                          title: Text(
                            r.problem,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            [
                              formatDate(context, r.at),
                              if (r.chosenOption case final o?) o.text,
                              if (r.solved != null) l10n.solvedScore(r.solved!),
                            ].join(', '),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => pushPage<void>(
                            context,
                            ProblemEditPage(record: r),
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
          const ExposureSection(),
          const CompassionSection(),
          SectionTitle(l10n.thoughtRecords),
          AsyncBody(
            value: ref.watch(thoughtRecordsProvider),
            builder: (records) {
              if (records.isEmpty) return Text(l10n.noThoughtRecordYet);
              final sorted = [...records]..sort((a, b) => b.at.compareTo(a.at));
              return Column(
                children: [
                  ShortList(
                    children: [
                      for (final r in sorted)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            r.situation.isEmpty
                                ? r.automaticThought
                                : r.situation,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            [
                              formatDate(context, r.at),
                              if (r.emotion.isNotEmpty) r.emotion,
                              if (r.intensityBefore case final before?)
                                r.intensityAfter == null
                                    ? '$before'
                                    : l10n.stressChange(
                                        before,
                                        r.intensityAfter!,
                                      ),
                            ].join(', '),
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _open(context, r),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
