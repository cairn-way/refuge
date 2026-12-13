/// Lines spoken during the soothing exercises, as (French, English). The
/// recordings in assets/voice/ come from tool/voice_assets.dart: run it again
/// after changing a line. This file must not import Flutter, so that the tool
/// can read it.
const voiceLines = <String, (String, String)>{
  'intro_slow_breathing': (
    "Suivez la voix. Inspirez par le nez pendant cinq secondes, puis expirez pendant cinq secondes. Ne forcez pas. Si le rythme vous gêne, respirez un peu plus vite. L'important est de ralentir. On commence.",
    'Follow the voice. Breathe in through your nose for five seconds, then breathe out for five seconds. Do not force it. If the pace is uncomfortable, go a little faster. What counts is slowing down. Here we go.',
  ),
  'intro_cyclic_sighing': (
    "Suivez la voix. Inspirez par le nez, puis prenez une seconde inspiration courte pour remplir complètement les poumons. Expirez ensuite lentement par la bouche, jusqu'au bout. Gardez une expiration plus longue que l'inspiration. On commence.",
    'Follow the voice. Breathe in through your nose, then take a second short breath in to fill your lungs completely. Then breathe out slowly through your mouth, all the way. Keep the exhale longer than the inhale. Here we go.',
  ),
  'intro_progressive_relaxation': (
    "Installez-vous assis ou allongé. Pour chaque groupe de muscles, contractez quelques secondes, assez pour sentir la tension mais sans aller jusqu'à la douleur. Quand la voix dit de relâcher, laissez aller d'un coup. Sautez une zone blessée ou douloureuse, et arrêtez si une crampe arrive. On commence.",
    'Sit or lie down. For each muscle group, tense for a few seconds, enough to feel the tension but not to the point of pain. When the voice tells you, let go all at once. Skip an injured or painful area, and stop if a cramp starts. Here we go.',
  ),
  'breathe_in': ('Inspirez.', 'Breathe in.'),
  'breathe_in_again': ('Encore un peu.', 'A little more.'),
  'breathe_out': ('Expirez lentement.', 'Breathe out slowly.'),
  'tense': ('Contractez.', 'Tense.'),
  'tense_hands': (
    'Les mains et les avant-bras. Vous allez serrer les poings.',
    'Hands and forearms. You will clench your fists.',
  ),
  'tense_upper_arms': (
    'Le haut des bras. Vous allez plier les coudes et serrer les bras contre le corps.',
    'Upper arms. You will bend your elbows and press your arms against your sides.',
  ),
  'tense_forehead': (
    'Le front et les yeux. Vous allez hausser les sourcils, puis fermer fort les yeux.',
    'Forehead and eyes. You will raise your eyebrows, then squeeze your eyes shut.',
  ),
  'tense_jaw': (
    "La mâchoire. Vous allez serrer les dents et tirer les coins de la bouche vers l'arrière.",
    'Jaw. You will clench your teeth and pull the corners of your mouth back.',
  ),
  'tense_neck': (
    'La nuque et les épaules. Vous allez monter les épaules vers les oreilles.',
    'Neck and shoulders. You will lift your shoulders up towards your ears.',
  ),
  'tense_back': (
    'Le dos et le ventre. Vous allez rapprocher les omoplates et rentrer le ventre.',
    'Back and stomach. You will pull your shoulder blades together and tighten your stomach.',
  ),
  'tense_thighs': (
    'Les cuisses et les fesses. Vous allez serrer les fesses et pousser les talons dans le sol.',
    'Thighs and buttocks. You will squeeze your buttocks and press your heels into the floor.',
  ),
  'tense_calves': (
    'Les mollets et les pieds. Vous allez tirer les pointes de pied vers vous.',
    'Calves and feet. You will pull your toes up towards you.',
  ),
  'release': (
    'Relâchez. Remarquez la différence entre la tension et la détente.',
    'Release. Notice the difference between tension and relaxation.',
  ),
  'done': ("L'exercice est terminé.", 'The exercise is over.'),
};

const voiceLanguages = ['fr', 'en'];

String voiceAsset(String line, String languageCode) =>
    'voice/${languageCode == 'fr' ? 'fr' : 'en'}/$line.ogg';
