import 'package:refuge/content/bilingual.dart';

class SeverityBand {
  const SeverityBand(this.min, this.label);

  final int min;
  final Bilingual label;
}

class Questionnaire {
  const Questionnaire({
    required this.id,
    required this.name,
    required this.purpose,
    required this.stem,
    required this.items,
    required this.options,
    required this.evidenceId,
    this.bands = const [],
    this.points,
    this.referralThreshold = 10,
    this.recallDays = 14,
    this.safetyItem,
    this.note,
  });

  final String id;
  final String name;
  final Bilingual purpose;
  final Bilingual stem;
  final List<Bilingual> items;
  final List<Bilingual> options;
  final String evidenceId;
  final List<SeverityBand> bands;
  final List<List<int>>? points;
  final int referralThreshold;
  final int? recallDays;
  final int? safetyItem;
  final Bilingual? note;

  int _points(int item, int answer) => points?[item][answer] ?? answer;

  int scoreOf(List<int> answers) {
    var score = 0;
    for (final (item, answer) in answers.indexed) {
      score += _points(item, answer);
    }
    return score;
  }

  int get maxScore {
    var max = 0;
    for (var item = 0; item < items.length; item++) {
      max += [for (var o = 0; o < options.length; o++) _points(item, o)]
          .reduce((a, b) => a > b ? a : b);
    }
    return max;
  }

  SeverityBand? band(int score) {
    SeverityBand? found;
    for (final b in bands) {
      if (score >= b.min) found = b;
    }
    return found;
  }

  String scoreText(int score) => '$score/$maxScore';

  bool aboveThreshold(int score) => score >= referralThreshold;

  /// True when the safety item (PHQ-9 item 9) got any answer but "never".
  bool flagsSafety(List<int> answers) {
    final item = safetyItem;
    return item != null && answers.length > item && answers[item] > 0;
  }
}

Questionnaire? questionnaireById(String id) =>
    questionnaires.where((q) => q.id == id).firstOrNull;

const _frequency = [
  Bilingual('Jamais', 'Not at all'),
  Bilingual('Plusieurs jours', 'Several days'),
  Bilingual('Plus de la moitié des jours', 'More than half the days'),
  Bilingual('Presque tous les jours', 'Nearly every day'),
];

const _minimal = Bilingual('minimal', 'minimal');
const _mild = Bilingual('léger', 'mild');
const _moderate = Bilingual('modéré', 'moderate');

const phq9 = Questionnaire(
  id: 'phq9',
  name: 'PHQ-9',
  purpose: Bilingual(
    'Symptômes dépressifs des deux dernières semaines.',
    'Depressive symptoms over the last two weeks.',
  ),
  stem: Bilingual(
    'Au cours des deux dernières semaines, à quelle fréquence avez-vous été gêné(e) par les problèmes suivants ?',
    'Over the last two weeks, how often have you been bothered by any of the following problems?',
  ),
  items: [
    Bilingual(
      "Peu d'intérêt ou de plaisir à faire les choses",
      'Little interest or pleasure in doing things',
    ),
    Bilingual(
      'Être triste, déprimé(e) ou désespéré(e)',
      'Feeling down, depressed, or hopeless',
    ),
    Bilingual(
      "Difficultés à s'endormir ou à rester endormi(e), ou dormir trop",
      'Trouble falling or staying asleep, or sleeping too much',
    ),
    Bilingual(
      "Se sentir fatigué(e) ou manquer d'énergie",
      'Feeling tired or having little energy',
    ),
    Bilingual(
      "Avoir peu d'appétit ou manger trop",
      'Poor appetite or overeating',
    ),
    Bilingual(
      "Avoir une mauvaise opinion de soi-même, ou avoir le sentiment d'être nul(le), ou d'avoir déçu sa famille ou s'être déçu(e) soi-même",
      'Feeling bad about yourself, or that you are a failure or have let yourself or your family down',
    ),
    Bilingual(
      'Avoir du mal à se concentrer, par exemple pour lire le journal ou regarder la télévision',
      'Trouble concentrating on things, such as reading the newspaper or watching television',
    ),
    Bilingual(
      "Bouger ou parler si lentement que les autres auraient pu le remarquer, ou au contraire être si agité(e) que vous avez eu du mal à tenir en place par rapport à d'habitude",
      'Moving or speaking so slowly that other people could have noticed, or the opposite, being so fidgety or restless that you have been moving around a lot more than usual',
    ),
    Bilingual(
      "Penser qu'il vaudrait mieux mourir ou envisager de vous faire du mal d'une manière ou d'une autre",
      'Thoughts that you would be better off dead, or of hurting yourself in some way',
    ),
  ],
  options: _frequency,
  bands: [
    SeverityBand(0, _minimal),
    SeverityBand(5, _mild),
    SeverityBand(10, _moderate),
    SeverityBand(15, Bilingual('modérément sévère', 'moderately severe')),
    SeverityBand(20, Bilingual('sévère', 'severe')),
  ],
  evidenceId: 'phq9',
  safetyItem: 8,
);

const gad7 = Questionnaire(
  id: 'gad7',
  name: 'GAD-7',
  purpose: Bilingual(
    "Symptômes d'anxiété des deux dernières semaines.",
    'Anxiety symptoms over the last two weeks.',
  ),
  stem: Bilingual(
    'Au cours des deux dernières semaines, à quelle fréquence avez-vous été gêné(e) par les problèmes suivants ?',
    'Over the last two weeks, how often have you been bothered by the following problems?',
  ),
  items: [
    Bilingual(
      "Sentiment de nervosité, d'anxiété ou de tension",
      'Feeling nervous, anxious, or on edge',
    ),
    Bilingual(
      "Incapable d'arrêter de s'inquiéter ou de contrôler ses inquiétudes",
      'Not being able to stop or control worrying',
    ),
    Bilingual(
      'Inquiétudes excessives à propos de différentes choses',
      'Worrying too much about different things',
    ),
    Bilingual('Difficulté à se détendre', 'Trouble relaxing'),
    Bilingual(
      'Agitation telle qu\'il est difficile de rester tranquille',
      'Being so restless that it is hard to sit still',
    ),
    Bilingual(
      'Devenir facilement contrarié(e) ou irritable',
      'Becoming easily annoyed or irritable',
    ),
    Bilingual(
      "Avoir peur que quelque chose d'épouvantable puisse arriver",
      'Feeling afraid, as if something awful might happen',
    ),
  ],
  options: _frequency,
  bands: [
    SeverityBand(0, _minimal),
    SeverityBand(5, _mild),
    SeverityBand(10, _moderate),
    SeverityBand(15, Bilingual('sévère', 'severe')),
  ],
  evidenceId: 'gad7',
);

const _agree = [1, 1, 0, 0];
const _disagree = [0, 0, 1, 1];

const aq10 = Questionnaire(
  id: 'aq10',
  name: 'AQ-10',
  purpose: Bilingual(
    "Repérage de traits autistiques chez l'adulte, pour savoir s'il faut demander un bilan.",
    'Screening for autistic traits in adults, to decide whether to ask for an assessment.',
  ),
  stem: Bilingual(
    'Pour chaque phrase, indiquez à quel point elle vous correspond.',
    'For each statement, say how much it applies to you.',
  ),
  items: [
    Bilingual(
      'Je remarque souvent de petits bruits que les autres ne remarquent pas',
      'I often notice small sounds when others do not',
    ),
    Bilingual(
      "Je me concentre généralement plus sur l'ensemble que sur les petits détails",
      'I usually concentrate more on the whole picture, rather than the small details',
    ),
    Bilingual(
      'Je trouve facile de faire plusieurs choses à la fois',
      'I find it easy to do more than one thing at once',
    ),
    Bilingual(
      'Si je suis interrompu(e), je peux reprendre très vite ce que je faisais',
      'If there is an interruption, I can switch back to what I was doing very quickly',
    ),
    Bilingual(
      "Je trouve facile de « lire entre les lignes » quand quelqu'un me parle",
      "I find it easy to 'read between the lines' when someone is talking to me",
    ),
    Bilingual(
      "Je sais repérer quand la personne qui m'écoute commence à s'ennuyer",
      'I know how to tell if someone listening to me is getting bored',
    ),
    Bilingual(
      "Quand je lis une histoire, j'ai du mal à comprendre les intentions des personnages",
      "When I'm reading a story, I find it difficult to work out the characters' intentions",
    ),
    Bilingual(
      "J'aime rassembler des informations sur des catégories de choses (types de voitures, d'oiseaux, de trains, de plantes, etc.)",
      'I like to collect information about categories of things (e.g. types of car, types of bird, types of train, types of plant etc)',
    ),
    Bilingual(
      "Je trouve facile de deviner ce que quelqu'un pense ou ressent rien qu'en regardant son visage",
      'I find it easy to work out what someone is thinking or feeling just by looking at their face',
    ),
    Bilingual(
      "J'ai du mal à comprendre les intentions des gens",
      "I find it difficult to work out people's intentions",
    ),
  ],
  options: [
    Bilingual("Tout à fait d'accord", 'Definitely agree'),
    Bilingual("Plutôt d'accord", 'Slightly agree'),
    Bilingual("Plutôt pas d'accord", 'Slightly disagree'),
    Bilingual("Pas du tout d'accord", 'Definitely disagree'),
  ],
  points: [
    _agree,
    _disagree,
    _disagree,
    _disagree,
    _disagree,
    _disagree,
    _agree,
    _agree,
    _disagree,
    _agree,
  ],
  referralThreshold: 6,
  recallDays: null,
  evidenceId: 'aq10',
  note: Bilingual(
    "L'AQ-10 mesure des traits stables, il est donc inutile de le repasser. Il est conçu pour les adultes sans déficience intellectuelle. La traduction française a été faite pour Refuge et n'a pas été validée. Questionnaire © Autism Research Centre, Université de Cambridge.",
    'The AQ-10 measures stable traits, so there is no point taking it again. It is designed for adults without a learning disability. Questionnaire © Autism Research Centre, University of Cambridge.',
  ),
);

const questionnaires = [phq9, gad7, aq10];
