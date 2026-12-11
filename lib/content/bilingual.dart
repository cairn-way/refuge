import 'package:flutter/widgets.dart';

class Bilingual {
  const Bilingual(this.fr, this.en);

  final String fr;
  final String en;

  String of(BuildContext context) =>
      pick(Localizations.localeOf(context).languageCode);

  String pick(String languageCode) => languageCode == 'fr' ? fr : en;
}
