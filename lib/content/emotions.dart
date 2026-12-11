import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/bilingual.dart';

class CoreEmotion {
  const CoreEmotion(this.id, this.name, this.color, this.nuances);

  final String id;
  final Bilingual name;
  final Color color;
  final Map<String, Bilingual> nuances;
}

const coreEmotions = [
  CoreEmotion('joy', Bilingual('Joie', 'Joy'), Color(0xFFF6D676), {
    'content': Bilingual('Content(e)', 'Happy'),
    'relieved': Bilingual('Soulagé(e)', 'Relieved'),
    'calm': Bilingual('Apaisé(e)', 'Calm'),
    'proud': Bilingual('Fier, fière', 'Proud'),
    'excited': Bilingual('Enthousiaste', 'Excited'),
    'grateful': Bilingual('Reconnaissant(e)', 'Grateful'),
    'amused': Bilingual('Amusé(e)', 'Amused'),
    'confident': Bilingual('Confiant(e)', 'Confident'),
  }),
  CoreEmotion('sadness', Bilingual('Tristesse', 'Sadness'), Color(0xFF93BDEB), {
    'disappointed': Bilingual('Déçu(e)', 'Disappointed'),
    'lonely': Bilingual('Seul(e)', 'Lonely'),
    'discouraged': Bilingual('Découragé(e)', 'Discouraged'),
    'empty': Bilingual('Vide', 'Empty'),
    'hurt': Bilingual('Blessé(e)', 'Hurt'),
    'down': Bilingual('Abattu(e)', 'Down'),
    'guilty': Bilingual('Coupable', 'Guilty'),
    'rejected': Bilingual('Rejeté(e)', 'Rejected'),
  }),
  CoreEmotion('fear', Bilingual('Peur', 'Fear'), Color(0xFFBEACEB), {
    'worried': Bilingual('Inquiet, inquiète', 'Worried'),
    'anxious': Bilingual('Anxieux, anxieuse', 'Anxious'),
    'overwhelmed': Bilingual('Débordé(e)', 'Overwhelmed'),
    'panicked': Bilingual('Paniqué(e)', 'Panicked'),
    'unsafe': Bilingual('Pas en sécurité', 'Unsafe'),
    'helpless': Bilingual('Impuissant(e)', 'Helpless'),
    'nervous': Bilingual('Nerveux, nerveuse', 'Nervous'),
    'inadequate': Bilingual('Pas à la hauteur', 'Not good enough'),
  }),
  CoreEmotion('anger', Bilingual('Colère', 'Anger'), Color(0xFFF19A90), {
    'annoyed': Bilingual('Agacé(e)', 'Annoyed'),
    'frustrated': Bilingual('Frustré(e)', 'Frustrated'),
    'unfair': Bilingual('Traité(e) injustement', 'Treated unfairly'),
    'furious': Bilingual('Furieux, furieuse', 'Furious'),
    'jealous': Bilingual('Jaloux, jalouse', 'Jealous'),
    'intruded': Bilingual('Envahi(e)', 'Intruded on'),
    'resentful': Bilingual('Plein(e) de rancœur', 'Resentful'),
    'criticised': Bilingual('Critiqué(e)', 'Criticised'),
  }),
  CoreEmotion('disgust', Bilingual('Dégoût', 'Disgust'), Color(0xFFA6D196), {
    'sickened': Bilingual('Écœuré(e)', 'Sickened'),
    'uncomfortable': Bilingual('Mal à l\'aise', 'Uncomfortable'),
    'ashamed': Bilingual('Honteux, honteuse', 'Ashamed'),
    'embarrassed': Bilingual('Gêné(e)', 'Embarrassed'),
    'contempt': Bilingual('Méprisant(e)', 'Contemptuous'),
    'revolted': Bilingual('Révolté(e)', 'Revolted'),
  }),
  CoreEmotion(
    'surprise',
    Bilingual('Surprise', 'Surprise'),
    Color(0xFFF6BE84),
    {
      'astonished': Bilingual('Étonné(e)', 'Astonished'),
      'confused': Bilingual('Confus(e)', 'Confused'),
      'lost': Bilingual('Perdu(e)', 'Lost'),
      'shocked': Bilingual('Choqué(e)', 'Shocked'),
      'caught_off_guard': Bilingual('Pris(e) de court', 'Caught off guard'),
      'amazed': Bilingual('Émerveillé(e)', 'Amazed'),
    },
  ),
];

const bodySignals = {
  'heart': Bilingual('Cœur qui bat vite', 'Racing heart'),
  'breath': Bilingual('Souffle court', 'Short of breath'),
  'throat': Bilingual('Gorge serrée', 'Tight throat'),
  'stomach': Bilingual('Ventre noué', 'Knotted stomach'),
  'tense': Bilingual('Mâchoire ou épaules tendues', 'Tense jaw or shoulders'),
  'hot': Bilingual('Chaleur, visage qui chauffe', 'Hot, flushed face'),
  'cold': Bilingual('Froid, frissons', 'Cold, shivers'),
  'tears': Bilingual('Envie de pleurer', 'Close to tears'),
  'heavy': Bilingual('Corps lourd, épuisé', 'Heavy, drained body'),
  'restless': Bilingual('Besoin de bouger', 'Need to move'),
  'blank': Bilingual('Tête vide', 'Mind gone blank'),
  'numb': Bilingual('Rien, comme engourdi(e)', 'Nothing, numb'),
};

CoreEmotion? coreOf(String id) {
  for (final core in coreEmotions) {
    if (core.id == id || core.nuances.containsKey(id)) return core;
  }
  return null;
}

String emotionLabel(BuildContext context, String id) =>
    emotionLabelIn(Localizations.localeOf(context).languageCode, id);

String emotionLabelIn(String languageCode, String id) {
  final core = coreOf(id);
  if (core == null) return bodySignals[id]?.pick(languageCode) ?? id;
  return (core.id == id ? core.name : core.nuances[id]!).pick(languageCode);
}

class EmotionSelection {
  const EmotionSelection({this.emotions = const [], this.signals = const []});

  final List<String> emotions;
  final List<String> signals;

  bool get isEmpty => emotions.isEmpty && signals.isEmpty;

  List<String> labels(String languageCode) => [
    for (final id in [...emotions, ...signals])
      emotionLabelIn(languageCode, id),
  ];
}
