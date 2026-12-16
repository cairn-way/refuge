import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/data/providers.dart';
import 'package:refuge/features/self_messages/media_playback.dart';
import 'package:refuge/features/self_messages/recording.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/services/media/media.dart';
import 'package:refuge/ui/ui.dart';

class SelfMessageEditPage extends ConsumerStatefulWidget {
  const SelfMessageEditPage({
    super.key,
    this.message,
    this.kind = SelfMessageKind.text,
    this.recording,
  });

  final SelfMessage? message;

  /// What a new message is.
  final SelfMessageKind kind;

  /// A video filmed just before the page opened.
  final Recording? recording;

  @override
  ConsumerState<SelfMessageEditPage> createState() =>
      _SelfMessageEditPageState();
}

class _SelfMessageEditPageState extends ConsumerState<SelfMessageEditPage> {
  late final String _id = widget.message?.id ?? newId();
  late final SelfMessageKind _kind = widget.message?.kind ?? widget.kind;
  late final _body = TextEditingController(text: widget.message?.body);
  late Recording? _recording = widget.recording;

  /// Set once the user records again over a saved recording.
  var _replaced = false;

  bool get _isText => _kind == SelfMessageKind.text;

  @override
  void dispose() {
    _body.dispose();
    super.dispose();
  }

  void _recorded(Recording recording) => setState(() {
    _recording = recording;
    _replaced = true;
  });

  Future<void> _filmAgain() async {
    final recording = await pushPage<Recording>(
      context,
      const VideoRecorderPage(),
    );
    if (recording != null) _recorded(recording);
  }

  Future<void> _save() async {
    final notifier = ref.read(selfMessagesProvider.notifier);
    final message = SelfMessage(
      id: _id,
      position: widget.message?.position ?? notifier.nextPosition,
      kind: _kind,
      body: _body.text.trim(),
      seconds: _recording?.seconds ?? widget.message?.seconds,
    );
    if (_isText) {
      await notifier.saveWith(message, null);
      return;
    }
    if (_recording case final recording?) {
      await notifier.saveWith(message, recording.mediaFor(_id));
    } else {
      await notifier.save(message);
    }
    ref.invalidate(mediaFileProvider(_id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final message = widget.message;
    final saved = message == null || _isText || _replaced
        ? null
        : ref.watch(mediaFileProvider(message.id));
    final media = _recording?.mediaFor(_id) ?? saved?.value;
    final hasMedia = media != null || (saved?.isLoading ?? false);
    return ListenableBuilder(
      listenable: _body,
      builder: (context, _) => EditorScaffold(
        title: switch (_kind) {
          SelfMessageKind.text => l10n.textMessage,
          SelfMessageKind.audio => l10n.audioMessage,
          SelfMessageKind.video => l10n.videoMessage,
        },
        canSave: _isText ? _body.text.trim().isNotEmpty : hasMedia,
        values: () => [_body.text.trim(), _recording],
        onSave: _save,
        onDelete: message == null
            ? null
            : () => ref.read(selfMessagesProvider.notifier).remove(message.id),
        deleteQuestion: l10n.deleteSelfMessageQuestion,
        children: [
          if (_isText)
            NoteField(
              controller: _body,
              label: l10n.selfMessageBody,
              hint: l10n.selfMessageBodyHint,
              maxLines: 8,
            )
          else ...[
            if (media != null) ...[
              MediaPlayback(
                key: ObjectKey(_recording ?? media),
                media: media,
                seconds: _recording?.seconds ?? message?.seconds,
              ),
              const SizedBox(height: 16),
            ] else if (saved?.isLoading ?? false)
              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: LinearProgressIndicator(),
              ),
            if (_kind == SelfMessageKind.audio)
              AudioRecorderButton(again: media != null, onRecorded: _recorded)
            else if (canRecordVideo)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton.icon(
                  onPressed: _filmAgain,
                  icon: const Icon(Icons.videocam_outlined),
                  label: Text(media == null ? l10n.film : l10n.filmAgain),
                ),
              ),
            const SizedBox(height: 24),
            NoteField(
              controller: _body,
              label: l10n.selfMessageTitle,
              hint: l10n.selfMessageTitleHint,
              maxLines: 2,
            ),
          ],
        ],
      ),
    );
  }
}
