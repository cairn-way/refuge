import 'package:refuge/content/bilingual.dart';
import 'package:refuge/content/exercises.dart';

enum MusclePhase { tense, release }

class MuscleGroup {
  const MuscleGroup(this.id, this.name, this.howToTense);

  final String id;
  final Bilingual name;
  final Bilingual howToTense;
}

typedef RelaxationMoment = ({int group, MusclePhase phase, double left});

class RelaxationProtocol implements SoothingExercise {
  const RelaxationProtocol({
    required this.id,
    required this.name,
    required this.summary,
    required this.instructions,
    required this.groups,
    required this.tenseSeconds,
    required this.releaseSeconds,
    required this.evidenceId,
  });

  @override
  final String id;
  @override
  final Bilingual name;
  @override
  final Bilingual summary;
  @override
  final Bilingual instructions;
  final List<MuscleGroup> groups;
  final int tenseSeconds;
  final int releaseSeconds;
  @override
  final String evidenceId;

  int get _groupSeconds => tenseSeconds + releaseSeconds;

  @override
  Duration get duration => Duration(seconds: groups.length * _groupSeconds);

  /// Null once every group has been tensed and released.
  RelaxationMoment? momentAt(double seconds) {
    final group = seconds ~/ _groupSeconds;
    if (seconds < 0 || group >= groups.length) return null;
    final into = seconds - group * _groupSeconds;
    return into < tenseSeconds
        ? (group: group, phase: MusclePhase.tense, left: tenseSeconds - into)
        : (
            group: group,
            phase: MusclePhase.release,
            left: _groupSeconds - into,
          );
  }
}

const progressiveRelaxation = RelaxationProtocol(
  id: 'progressive_relaxation',
  name: Bilingual(
    'Relaxation musculaire progressive',
    'Progressive muscle relaxation',
  ),
  summary: Bilingual(
    'Contracter puis relâcher 8 groupes de muscles, 5 minutes.',
    'Tense then release 8 muscle groups, 5 minutes.',
  ),
  instructions: Bilingual(
    "Installez-vous assis ou allongé. Pour chaque groupe de muscles, contractez pendant quelques secondes, assez pour sentir la tension mais sans aller jusqu'à la douleur. Puis relâchez d'un coup et laissez les muscles se détendre en remarquant la différence. Sautez une zone blessée ou douloureuse, et arrêtez si une crampe arrive. Les effets mesurés viennent d'une pratique régulière, une ou deux fois par jour pendant plusieurs semaines.",
    'Sit or lie down. For each muscle group, tense for a few seconds, enough to feel the tension but not to the point of pain. Then let go all at once and let the muscles relax, noticing the difference. Skip an injured or painful area, and stop if a cramp starts. The measured effects come from regular practice, once or twice a day for several weeks.',
  ),
  groups: [
    MuscleGroup(
      'hands',
      Bilingual('Mains et avant-bras', 'Hands and forearms'),
      Bilingual('Serrez les poings.', 'Clench your fists.'),
    ),
    MuscleGroup(
      'upper_arms',
      Bilingual('Haut des bras', 'Upper arms'),
      Bilingual(
        'Pliez les coudes et serrez les bras contre le corps.',
        'Bend your elbows and press your arms against your sides.',
      ),
    ),
    MuscleGroup(
      'forehead',
      Bilingual('Front et yeux', 'Forehead and eyes'),
      Bilingual(
        'Haussez les sourcils, puis fermez fort les yeux.',
        'Raise your eyebrows, then squeeze your eyes shut.',
      ),
    ),
    MuscleGroup(
      'jaw',
      Bilingual('Mâchoire', 'Jaw'),
      Bilingual(
        "Serrez les dents et tirez les coins de la bouche vers l'arrière.",
        'Clench your teeth and pull the corners of your mouth back.',
      ),
    ),
    MuscleGroup(
      'neck',
      Bilingual('Nuque et épaules', 'Neck and shoulders'),
      Bilingual(
        'Montez les épaules vers les oreilles.',
        'Lift your shoulders up towards your ears.',
      ),
    ),
    MuscleGroup(
      'back',
      Bilingual('Dos et ventre', 'Back and stomach'),
      Bilingual(
        'Rapprochez les omoplates et rentrez le ventre.',
        'Pull your shoulder blades together and tighten your stomach.',
      ),
    ),
    MuscleGroup(
      'thighs',
      Bilingual('Cuisses et fesses', 'Thighs and buttocks'),
      Bilingual(
        'Serrez les fesses et poussez les talons dans le sol.',
        'Squeeze your buttocks and press your heels into the floor.',
      ),
    ),
    MuscleGroup(
      'calves',
      Bilingual('Mollets et pieds', 'Calves and feet'),
      Bilingual(
        'Tirez les pointes de pied vers vous.',
        'Pull your toes up towards you.',
      ),
    ),
  ],
  tenseSeconds: 7,
  releaseSeconds: 30,
  evidenceId: 'progressive_relaxation',
);
