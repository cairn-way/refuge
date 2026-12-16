import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/crisis/imagined_place_view.dart';
import 'package:refuge/features/self_messages/self_messages_view.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openCrisisPlan(BuildContext context, CrisisPlan plan) =>
    pushInstant<void>(context, CrisisPlanView(plan: plan));

final nightButton = OutlinedButton.styleFrom(
  foregroundColor: AppColors.nightText,
  side: const BorderSide(color: AppColors.nightMuted),
  padding: const EdgeInsets.all(20),
  textStyle: const TextStyle(fontSize: 20),
);

class CrisisPlanView extends ConsumerWidget {
  const CrisisPlanView({super.key, required this.plan});

  final CrisisPlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final place = ref.watch(imaginedPlaceProvider).value;
    final messages = ref.watch(selfMessagesProvider).value ?? const [];
    Widget section(String title, String body) => Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: AppColors.nightMuted, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: const TextStyle(
              color: AppColors.nightText,
              fontSize: 26,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
    return KeepScreenOn(
      idleLimit: const Duration(minutes: 10),
      child: Scaffold(
        backgroundColor: AppColors.nightBackground,
        body: SafeArea(
          child: PageBody(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: l10n.close,
                  iconSize: 32,
                  color: AppColors.nightText,
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              if (plan.whatHelps.isNotEmpty)
                section(l10n.planDoNow, plan.whatHelps),
              if (messages.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: OutlinedButton.icon(
                    style: nightButton,
                    onPressed: () => pushInstant<void>(
                      context,
                      SelfMessagesView(messages: messages),
                    ),
                    icon: const Icon(Icons.record_voice_over_outlined),
                    label: Text(l10n.mySelfMessages),
                  ),
                ),
              if (plan.safePlace.isNotEmpty)
                section(l10n.planGoTo, plan.safePlace),
              if (place != null && !place.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: OutlinedButton.icon(
                    style: nightButton,
                    onPressed: () => openImaginedPlace(context, place),
                    icon: const Icon(Icons.landscape_outlined),
                    label: Text(l10n.goToImaginedPlace),
                  ),
                ),
              if (plan.messageForOthers.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: OutlinedButton.icon(
                    style: nightButton,
                    onPressed: () => pushInstant<void>(
                      context,
                      _MessageScreen(message: plan.messageForOthers),
                    ),
                    icon: const Icon(Icons.front_hand_outlined),
                    label: Text(l10n.showMessage),
                  ),
                ),
              if (plan.contactPhone.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: OutlinedButton.icon(
                    style: nightButton,
                    onPressed: () => launchUrl(
                      Uri(
                        scheme: 'sms',
                        path: plan.contactPhone.replaceAll(' ', ''),
                      ),
                    ),
                    icon: const Icon(Icons.sms_outlined),
                    label: Text(
                      l10n.textContact(
                        plan.contactName.isEmpty
                            ? plan.contactPhone
                            : plan.contactName,
                      ),
                    ),
                  ),
                ),
              if (plan.warningSigns.isNotEmpty)
                section(l10n.planSigns, plan.warningSigns),
              if (plan.askOthers.isNotEmpty)
                section(l10n.planAskOthers, plan.askOthers),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageScreen extends StatelessWidget {
  const _MessageScreen({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.of(context).pop(),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 34,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
