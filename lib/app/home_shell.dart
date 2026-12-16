import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/app/quick_actions.dart';
import 'package:refuge/app/reminder_sync.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/activities/activities_tab.dart';
import 'package:refuge/features/backup/backup_page.dart';
import 'package:refuge/features/breathing/breathing_tab.dart';
import 'package:refuge/features/crisis/crisis_plan_edit_page.dart';
import 'package:refuge/features/crisis/crisis_plan_view.dart';
import 'package:refuge/features/crisis/crisis_tab.dart';
import 'package:refuge/features/info/help_page.dart';
import 'package:refuge/features/info/sources_page.dart';
import 'package:refuge/features/measure/measure_tab.dart';
import 'package:refuge/features/reminders/reminders_page.dart';
import 'package:refuge/features/report/report_page.dart';
import 'package:refuge/features/thoughts/thoughts_tab.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/notifications.dart';
import 'package:refuge/ui/ui.dart';
import 'package:url_launcher/url_launcher.dart';

const wideLayoutMinWidth = 840.0;

final _releases = Uri.https('github.com', '/cairn-way/refuge/releases/latest');

typedef _Tab = ({
  IconData icon,
  IconData selectedIcon,
  String Function(AppLocalizations l10n) label,
  Widget page,
});

final List<_Tab> _tabs = [
  (
    icon: Icons.air_outlined,
    selectedIcon: Icons.air,
    label: (l10n) => l10n.navBreathe,
    page: const BreathingTab(),
  ),
  (
    icon: Icons.monitor_heart_outlined,
    selectedIcon: Icons.monitor_heart,
    label: (l10n) => l10n.navMeasure,
    page: const MeasureTab(),
  ),
  (
    icon: Icons.event_available_outlined,
    selectedIcon: Icons.event_available,
    label: (l10n) => l10n.navActivities,
    page: const ActivitiesTab(),
  ),
  (
    icon: Icons.edit_note_outlined,
    selectedIcon: Icons.edit_note,
    label: (l10n) => l10n.navThoughts,
    page: const ThoughtsTab(),
  ),
  (
    icon: Icons.calendar_month_outlined,
    selectedIcon: Icons.calendar_month,
    label: (l10n) => l10n.navCrisis,
    page: const CrisisTab(),
  ),
];

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key, this.trial = kIsWeb});

  /// The web build keeps its data in the browser without encryption, and
  /// says so when it opens.
  final bool trial;

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  var _index = 0;
  var _started = false;
  late var _trialNotice = widget.trial;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    setUpShortcuts(AppLocalizations.of(context), _onShortcut);
    if (notificationsAvailable) {
      keepRemindersInSync(ref, () => AppLocalizations.of(context));
    }
  }

  void _onShortcut(Shortcut shortcut) {
    if (!mounted) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
    switch (shortcut) {
      case Shortcut.plan:
        _openPlan();
      case Shortcut.help:
        openHelp(context);
      case Shortcut.breathe:
        setState(() => _index = 0);
    }
  }

  Future<void> _openPlan() async {
    final plan = await ref.read(crisisPlanProvider.future);
    final messages = await ref.read(selfMessagesProvider.future);
    final place = await ref.read(imaginedPlaceProvider.future);
    if (!mounted) return;
    if (plan.isEmpty && messages.isEmpty && place.isEmpty) {
      await pushPage<void>(context, CrisisPlanEditPage(plan: plan));
    } else {
      await openCrisisPlan(context, plan);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tabs = IndexedStack(
      index: _index,
      children: [for (final t in _tabs) t.page],
    );
    final body = _trialNotice
        ? Column(
            children: [
              MaterialBanner(
                leading: const Icon(Icons.info_outline),
                content: Text(l10n.trialNotice),
                actions: [
                  TextButton(
                    onPressed: () => launchUrl(_releases),
                    child: Text(l10n.trialGetApp),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _trialNotice = false),
                    child: Text(l10n.close),
                  ),
                ],
              ),
              Expanded(child: tabs),
            ],
          )
        : tabs;
    void select(int i) => setState(() => _index = i);

    final appBar = AppBar(
      title: Text(
        l10n.appTitle,
        style: theme.textTheme.titleLarge?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
      actions: [
        IconButton(
          tooltip: l10n.crisisPlan,
          icon: const Icon(Icons.shield_outlined),
          onPressed: _openPlan,
        ),
        const Padding(padding: EdgeInsets.only(left: 4), child: HelpButton()),
        PopupMenuButton<void>(
          itemBuilder: (context) => [
            for (final (label, page) in [
              (l10n.reportTitle, const ReportPage()),
              if (notificationsAvailable)
                (l10n.reminders, const RemindersPage()),
              (l10n.backup, const BackupPage()),
              (l10n.about, const SourcesPage()),
            ])
              PopupMenuItem(
                onTap: () => pushPage<void>(context, page),
                child: Text(label),
              ),
          ],
        ),
      ],
    );

    if (MediaQuery.sizeOf(context).width >= wideLayoutMinWidth) {
      return Scaffold(
        appBar: appBar,
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _index,
              onDestinationSelected: select,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final t in _tabs)
                  NavigationRailDestination(
                    icon: Icon(t.icon),
                    selectedIcon: Icon(t.selectedIcon),
                    label: Text(t.label(l10n)),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: body),
          ],
        ),
      );
    }
    return Scaffold(
      appBar: appBar,
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: select,
        destinations: [
          for (final t in _tabs)
            NavigationDestination(
              icon: Icon(t.icon),
              selectedIcon: Icon(t.selectedIcon),
              label: t.label(l10n),
            ),
        ],
      ),
    );
  }
}
