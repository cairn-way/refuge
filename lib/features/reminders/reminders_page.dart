import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/reminders/check_in_schedule.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/notifications.dart';
import 'package:refuge/ui/ui.dart';

class RemindersPage extends ConsumerStatefulWidget {
  const RemindersPage({super.key});

  @override
  ConsumerState<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends ConsumerState<RemindersPage> {
  var _denied = false;

  Future<void> _save(ReminderSettings settings, {bool enabling = false}) async {
    if (enabling) {
      final granted = await ref
          .read(reminderSchedulerProvider)
          .requestPermission();
      setState(() => _denied = !granted);
      if (!granted) return;
    }
    await ref.read(reminderSettingsProvider.notifier).save(settings);
  }

  Future<TimeOfDayValue?> _pickTime(TimeOfDayValue current) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
    );
    return picked == null ? null : (hour: picked.hour, minute: picked.minute);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final settings = ref.watch(reminderSettingsProvider);
    final results = ref.watch(questionnaireResultsProvider).value;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reminders)),
      body: AsyncBody(
        value: settings,
        builder: (s) {
          final next = results == null
              ? null
              : nextCheckIn(now: DateTime.now(), settings: s, results: results);
          return PageBody(
            children: [
              IntroCard(text: l10n.remindersIntro),
              if (_denied) ...[
                const SizedBox(height: 12),
                Text(
                  l10n.notificationsDenied,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ],
              const SizedBox(height: 12),
              SwitchListTile(
                title: Text(l10n.activityReminder),
                subtitle: Text(l10n.activityReminderHint),
                value: s.activity,
                onChanged: (v) => _save(s.copyWith(activity: v), enabling: v),
              ),
              if (s.activity)
                ListTile(
                  leading: const Icon(Icons.schedule),
                  title: Text(
                    l10n.reminderTime(formatTimeValue(context, s.activityTime)),
                  ),
                  onTap: () async {
                    final t = await _pickTime(s.activityTime);
                    if (t != null) await _save(s.copyWith(activityTime: t));
                  },
                ),
              const Divider(),
              SwitchListTile(
                title: Text(l10n.checkInReminder),
                subtitle: Text(l10n.checkInReminderHint),
                value: s.checkIn,
                onChanged: (v) => _save(
                  s.copyWith(
                    checkIn: v,
                    checkInSince: () => v ? DateTime.now() : null,
                  ),
                  enabling: v,
                ),
              ),
              if (s.checkIn) ...[
                ListTile(
                  leading: const Icon(Icons.schedule),
                  title: Text(
                    l10n.reminderTime(formatTimeValue(context, s.checkInTime)),
                  ),
                  onTap: () async {
                    final t = await _pickTime(s.checkInTime);
                    if (t != null) await _save(s.copyWith(checkInTime: t));
                  },
                ),
                if (next != null)
                  ListTile(
                    leading: const Icon(Icons.event),
                    title: Text(
                      l10n.nextReminder(formatDateTime(context, next)),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
