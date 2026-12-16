import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/crisis/crisis_plan_view.dart';
import 'package:refuge/features/self_messages/media_playback.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

/// The messages during a crisis, one at a time, on the dark plan colours.
class SelfMessagesView extends StatefulWidget {
  const SelfMessagesView({super.key, required this.messages});

  final List<SelfMessage> messages;

  @override
  State<SelfMessagesView> createState() => _SelfMessagesViewState();
}

class _SelfMessagesViewState extends State<SelfMessagesView> {
  var _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final message = widget.messages[_index];
    final count = widget.messages.length;
    final last = _index == count - 1;
    return Scaffold(
      backgroundColor: AppColors.nightBackground,
      body: SafeArea(
        child: PageBody(
          children: [
            Row(
              children: [
                if (count > 1)
                  Text(
                    l10n.messagePosition(_index + 1, count),
                    style: const TextStyle(
                      color: AppColors.nightMuted,
                      fontSize: 16,
                    ),
                  ),
                const Spacer(),
                IconButton(
                  tooltip: l10n.close,
                  iconSize: 32,
                  color: AppColors.nightText,
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _Message(key: ValueKey(message.id), message: message),
            const SizedBox(height: 40),
            if (!last)
              OutlinedButton.icon(
                style: nightButton,
                onPressed: () => setState(() => _index++),
                icon: const Icon(Icons.arrow_forward),
                label: Text(l10n.nextMessage),
              ),
            if (_index > 0)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.nightMuted,
                  ),
                  onPressed: () => setState(() => _index--),
                  icon: const Icon(Icons.arrow_back),
                  label: Text(l10n.previousMessage),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Message extends ConsumerWidget {
  const _Message({super.key, required this.message});

  final SelfMessage message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = message.body.isEmpty
        ? null
        : Text(
            message.body,
            style: TextStyle(
              color: AppColors.nightText,
              fontSize: message.kind == SelfMessageKind.text ? 30 : 22,
              height: 1.35,
            ),
          );
    if (message.kind == SelfMessageKind.text) return text!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        switch (ref.watch(mediaFileProvider(message.id))) {
          AsyncData(value: final media?) => MediaPlayback(
            media: media,
            seconds: message.seconds,
            color: AppColors.nightText,
          ),
          AsyncLoading() => const LinearProgressIndicator(),
          _ => const SizedBox.shrink(),
        },
        if (text != null) ...[const SizedBox(height: 24), text],
      ],
    );
  }
}
