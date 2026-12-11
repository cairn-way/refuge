import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/reminders/check_in_schedule.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/notifications.dart';

final reminderInputsProvider =
    FutureProvider<(ReminderSettings, List<QuestionnaireResult>)>(
      (ref) async => (
        await ref.watch(reminderSettingsProvider.future),
        await ref.watch(questionnaireResultsProvider.future),
      ),
    );

/// Reschedules the notifications whenever the settings or the questionnaire
/// results change, so the check-in date follows the last PHQ-9 or GAD-7.
void keepRemindersInSync(WidgetRef ref, AppLocalizations Function() l10n) {
  ref.listenManual(reminderInputsProvider, (previous, next) {
    final (settings, results) = next.value ?? (null, null);
    if (settings == null || results == null) return;
    final before = previous?.value?.$1;
    final wasOn = before != null && (before.activity || before.checkIn);
    if (!settings.activity && !settings.checkIn && !wasOn) return;
    syncReminders(
      scheduler: ref.read(reminderSchedulerProvider),
      settings: settings,
      results: results,
      texts: reminderTexts(l10n()),
    );
  }, fireImmediately: true);
}
