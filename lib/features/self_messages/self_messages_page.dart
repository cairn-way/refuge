import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/self_messages/recording.dart';
import 'package:refuge/features/self_messages/self_message_edit_page.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/media/media.dart';
import 'package:refuge/ui/ui.dart';

IconData selfMessageIcon(SelfMessageKind kind) => switch (kind) {
  SelfMessageKind.text => Icons.notes,
  SelfMessageKind.audio => Icons.mic_none,
  SelfMessageKind.video => Icons.videocam_outlined,
};

/// Writing, recording and ordering the messages, on a calm day.
class SelfMessagesPage extends ConsumerWidget {
  const SelfMessagesPage({super.key});

  Future<void> _film(BuildContext context) async {
    final recording = await pushPage<Recording>(
      context,
      const VideoRecorderPage(),
    );
    if (recording == null || !context.mounted) return;
    await pushPage<void>(
      context,
      SelfMessageEditPage(kind: SelfMessageKind.video, recording: recording),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.selfMessages)),
      body: AsyncBody(
        value: ref.watch(selfMessagesProvider),
        builder: (messages) => PageBody(
          children: [
            Text(l10n.selfMessagesIntro, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            IntroCard(text: l10n.selfMessagesIdeas),
            ActionCard(
              outlined: true,
              title: l10n.selfMessagesLoopTitle,
              body: l10n.selfMessagesLoop,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: () =>
                      pushPage<void>(context, const SelfMessageEditPage()),
                  icon: Icon(selfMessageIcon(SelfMessageKind.text)),
                  label: Text(l10n.addTextMessage),
                ),
                FilledButton.tonalIcon(
                  onPressed: () => pushPage<void>(
                    context,
                    const SelfMessageEditPage(kind: SelfMessageKind.audio),
                  ),
                  icon: Icon(selfMessageIcon(SelfMessageKind.audio)),
                  label: Text(l10n.addAudioMessage),
                ),
                if (canRecordVideo)
                  FilledButton.tonalIcon(
                    onPressed: () => _film(context),
                    icon: Icon(selfMessageIcon(SelfMessageKind.video)),
                    label: Text(l10n.addVideoMessage),
                  ),
              ],
            ),
            SectionTitle(l10n.mySelfMessages),
            if (messages.isEmpty)
              Text(l10n.noSelfMessage)
            else ...[
              if (messages.length > 1)
                Text(l10n.reorderHint, style: theme.textTheme.bodySmall),
              ReorderableListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                buildDefaultDragHandles: false,
                onReorderItem: (from, to) {
                  final reordered = [...messages];
                  reordered.insert(to, reordered.removeAt(from));
                  ref
                      .read(selfMessagesProvider.notifier)
                      .reorder(reordered)
                      .catchError((Object e) {
                        if (context.mounted) showError(context, e);
                      });
                },
                children: [
                  for (final (i, m) in messages.indexed)
                    ListTile(
                      key: ValueKey(m.id),
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(selfMessageIcon(m.kind)),
                      title: Text(
                        m.body.isEmpty ? _kindLabel(l10n, m.kind) : m.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: m.seconds == null
                          ? null
                          : Text(_duration(m.seconds!)),
                      trailing: ReorderableDragStartListener(
                        index: i,
                        child: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Icon(Icons.drag_handle),
                        ),
                      ),
                      onTap: () => pushPage<void>(
                        context,
                        SelfMessageEditPage(message: m),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String _kindLabel(AppLocalizations l10n, SelfMessageKind kind) =>
    switch (kind) {
      SelfMessageKind.text => l10n.textMessage,
      SelfMessageKind.audio => l10n.audioMessage,
      SelfMessageKind.video => l10n.videoMessage,
    };

String _duration(int seconds) =>
    '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
