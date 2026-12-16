import 'package:material_ui/material_ui.dart';

import 'package:refuge/data/models.dart';
import 'package:refuge/features/crisis/crisis_plan_view.dart';
import 'package:refuge/l10n/app_localizations.dart';
import 'package:refuge/ui/ui.dart';

Future<void> openImaginedPlace(BuildContext context, ImaginedPlace place) =>
    pushInstant<void>(context, ImaginedPlaceView(place: place));

/// One sense at a time, on the same dark screen as the crisis plan, so that
/// there is a single thing to read at each step.
class ImaginedPlaceView extends StatefulWidget {
  const ImaginedPlaceView({super.key, required this.place});

  final ImaginedPlace place;

  @override
  State<ImaginedPlaceView> createState() => _ImaginedPlaceViewState();
}

class _ImaginedPlaceViewState extends State<ImaginedPlaceView> {
  var _step = 0;

  List<(String?, String)> _steps(AppLocalizations l10n) {
    final place = widget.place;
    return [
      (
        null,
        place.name.isEmpty ? l10n.placeGoThere : l10n.placeGoTo(place.name),
      ),
      if (place.sight.isNotEmpty) (l10n.placeYouSee, place.sight),
      if (place.sound.isNotEmpty) (l10n.placeYouHear, place.sound),
      if (place.touch.isNotEmpty) (l10n.placeYouFeel, place.touch),
      if (place.smell.isNotEmpty) (l10n.placeYouSmell, place.smell),
      (null, l10n.placeStay),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final steps = _steps(l10n);
    final (label, text) = steps[_step];
    final last = _step == steps.length - 1;
    return KeepScreenOn(
      idleLimit: const Duration(minutes: 10),
      child: Scaffold(
        backgroundColor: AppColors.nightBackground,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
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
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (label != null) ...[
                          Text(
                            label,
                            style: const TextStyle(
                              color: AppColors.nightMuted,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                        Text(
                          text,
                          style: const TextStyle(
                            color: AppColors.nightText,
                            fontSize: 26,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  style: nightButton,
                  onPressed: last
                      ? () => Navigator.of(context).pop()
                      : () => setState(() => _step++),
                  child: Text(last ? l10n.placeDone : l10n.placeNext),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
