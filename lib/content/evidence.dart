import 'package:refuge/content/bilingual.dart';

enum EvidenceLevel {
  strong,
  moderate,
  limited,
  validatedMeasure,
  clinicalConsensus,
}

class Evidence {
  const Evidence({
    required this.id,
    required this.title,
    required this.level,
    required this.summary,
    required this.references,
  });

  final String id;
  final Bilingual title;
  final EvidenceLevel level;
  final Bilingual summary;
  final List<String> references;
}

class Excluded {
  const Excluded({
    required this.title,
    required this.reason,
    this.references = const [],
  });

  final Bilingual title;
  final Bilingual reason;
  final List<String> references;
}

const evidence = [
  Evidence(
    id: 'behavioural_activation',
    title: Bilingual('Activation comportementale', 'Behavioural activation'),
    level: EvidenceLevel.strong,
    summary: Bilingual(
      "On planifie des activités qui font plaisir ou qui donnent un sentiment d'accomplissement, on les fait même sans en avoir envie, puis on note ce qu'elles ont apporté. Contre la dépression, des méta-analyses d'essais randomisés la trouvent aussi efficace que la thérapie cognitive et comportementale complète, et un grand essai (COBRA) l'a confirmé en 2016. Ces résultats viennent surtout de prises en charge avec un thérapeute. Seul, avec une application, il faut s'attendre à un effet plus petit.",
      'You plan activities that bring pleasure or a sense of achievement, do them even without feeling like it, then note what they brought. For depression, meta-analyses of randomised trials find it as effective as full cognitive behavioural therapy, and a large trial (COBRA) confirmed this in 2016. These results mostly come from therapist-led treatment. On your own, with an app, expect a smaller effect.',
    ),
    references: [
      'Cuijpers P, van Straten A, Warmerdam L. Behavioral activation treatments of depression: a meta-analysis. Clinical Psychology Review. 2007;27(3):318-326.',
      'Ekers D, Richards D, Gilbody S. A meta-analysis of randomized trials of behavioural treatment of depression. Psychological Medicine. 2008;38(5):611-623.',
      'Ekers D, Webster L, Van Straten A, Cuijpers P, Richards D, Gilbody S. Behavioural activation for depression; an update of meta-analysis of effectiveness and sub group analysis. PLoS One. 2014;9(6):e100100.',
      'Richards DA, Ekers D, McMillan D, et al. Cost and Outcome of Behavioural Activation versus Cognitive Behavioural Therapy for Depression (COBRA): a randomised, controlled, non-inferiority trial. The Lancet. 2016;388(10047):871-880.',
    ],
  ),
  Evidence(
    id: 'thought_record',
    title: Bilingual('Fiche de pensées', 'Thought record'),
    level: EvidenceLevel.moderate,
    summary: Bilingual(
      "La fiche de pensées vient de la thérapie cognitive et comportementale (TCC). L'efficacité de la TCC contre l'anxiété et la dépression est établie par de nombreuses méta-analyses. L'exercice fait seul a été moins étudié. Il fait partie des programmes de TCC en autonomie, dont l'effet est réel mais, à court terme, plus faible qu'avec un accompagnement, surtout quand les symptômes sont importants.",
      'The thought record comes from cognitive behavioural therapy (CBT). Many meta-analyses show CBT works for anxiety and depression. The exercise on its own has been studied less. It is part of self-guided CBT programmes, which have a real effect, but in the short term a smaller one than guided programmes, especially when symptoms are severe.',
    ),
    references: [
      'Hofmann SG, Asnaani A, Vonk IJJ, Sawyer AT, Fang A. The efficacy of cognitive behavioral therapy: a review of meta-analyses. Cognitive Therapy and Research. 2012;36(5):427-440.',
      'Karyotaki E, Efthimiou O, Miguel C, et al. Internet-based cognitive behavioral therapy for depression: a systematic review and individual patient data network meta-analysis. JAMA Psychiatry. 2021;78(4):361-371.',
    ],
  ),
  Evidence(
    id: 'problem_solving',
    title: Bilingual('Résolution de problèmes', 'Problem solving'),
    level: EvidenceLevel.moderate,
    summary: Bilingual(
      "On définit le problème, on liste toutes les solutions sans les juger, on pèse le pour et le contre, on en essaie une, puis on fait le bilan. Contre la dépression, les méta-analyses d'essais randomisés trouvent la thérapie de résolution de problèmes efficace, à peu près autant que les autres psychothérapies. Ces essais portent surtout sur des séances avec un thérapeute. Utilisée seule, avec une application, il faut s'attendre à un effet plus petit.",
      'You define the problem, list every solution without judging, weigh pros and cons, try one, then review. For depression, meta-analyses of randomised trials find problem-solving therapy effective, about as much as other psychotherapies. These trials are mostly therapist-led. On your own, with an app, expect a smaller effect.',
    ),
    references: [
      'Cuijpers P, de Wit L, Kleiboer A, Karyotaki E, Ebert DD. Problem-solving therapy for adult depression: an updated meta-analysis. European Psychiatry. 2018;48:27-37.',
      "Bell AC, D'Zurilla TJ. Problem-solving therapy for depression: a meta-analysis. Clinical Psychology Review. 2009;29(4):348-353.",
    ],
  ),
  Evidence(
    id: 'exposure',
    title: Bilingual('Exposition graduée', 'Graded exposure'),
    level: EvidenceLevel.moderate,
    summary: Bilingual(
      "On affronte petit à petit les situations qu'une peur fait éviter, de la plus facile à la plus difficile, sans fuir, pour vérifier si ce qu'on craint arrive vraiment. Contre les phobies, une méta-analyse de 33 essais randomisés trouve un effet important, supérieur au placebo et aux autres traitements, et l'exposition est la base des thérapies cognitives et comportementales de l'anxiété. Noter sa crainte avant et ce qui s'est passé après suit l'approche actuelle de l'exposition : vérifier ses attentes plutôt qu'attendre que la peur baisse. Les programmes d'auto-assistance contre l'anxiété font mieux qu'une liste d'attente. Chez l'adulte autiste, les essais de thérapie cognitive et comportementale sont rares et petits, avec un effet faible et incertain sur l'anxiété ressentie. L'exposition sert pour une peur disproportionnée, pas pour supporter une surcharge sensorielle.",
      'You gradually face the situations a fear makes you avoid, from the easiest to the hardest, without escaping, to check whether what you fear really happens. For phobias, a meta-analysis of 33 randomised trials finds a large effect, better than placebo and other treatments, and exposure is the basis of cognitive behavioural therapy for anxiety. Writing down your fear before and what happened afterwards follows the current approach to exposure: testing your expectations rather than waiting for the fear to drop. Self-help programmes for anxiety do better than a waiting list. In autistic adults, trials of cognitive behavioural therapy are few and small, with a small and uncertain effect on self-reported anxiety. Exposure is for a disproportionate fear, not for putting up with sensory overload.',
    ),
    references: [
      'Wolitzky-Taylor KB, Horowitz JD, Powers MB, Telch MJ. Psychological approaches in the treatment of specific phobias: a meta-analysis. Clinical Psychology Review. 2008;28(6):1021-1037.',
      'Carpenter JK, Andrews LA, Witcraft SM, Powers MB, Smits JAJ, Hofmann SG. Cognitive behavioral therapy for anxiety and related disorders: a meta-analysis of randomized placebo-controlled trials. Depression and Anxiety. 2018;35(6):502-514.',
      'Craske MG, Treanor M, Conway CC, Zbozinek T, Vervliet B. Maximizing exposure therapy: an inhibitory learning approach. Behaviour Research and Therapy. 2014;58:10-23.',
      'Lewis C, Pearce J, Bisson JI. Efficacy, cost-effectiveness and acceptability of self-help interventions for anxiety disorders: systematic review. British Journal of Psychiatry. 2012;200(1):15-21.',
      'Weston L, Hodgekins J, Langdon PE. Effectiveness of cognitive behavioural therapy with people who have autistic spectrum disorders: a systematic review and meta-analysis. Clinical Psychology Review. 2016;49:41-54.',
      'Spain D, Sin J, Chalder T, Murphy D, Happé F. Cognitive behaviour therapy for adults with autism spectrum disorders and psychiatric co-morbidity: a review. Research in Autism Spectrum Disorders. 2015;9:151-162.',
    ],
  ),
  Evidence(
    id: 'sleep_diary',
    title: Bilingual('Journal du sommeil', 'Sleep diary'),
    level: EvidenceLevel.moderate,
    summary: Bilingual(
      "La thérapie cognitive et comportementale de l'insomnie (TCC-I) est le traitement recommandé en premier contre l'insomnie chronique de l'adulte, par les recommandations américaine et européenne. Ses versions sur Internet, sans thérapeute, ont aussi montré leur efficacité dans des essais randomisés. Le journal du sommeil en est la base, et Refuge reprend les questions principales du journal de consensus. Les conseils affichés (se lever quand on ne dort pas, lit réservé au sommeil, lever à heure fixe) viennent du contrôle du stimulus, une des composantes de la TCC-I. Refuge ne propose pas la TCC-I complète, c'est pourquoi le niveau est moyen. Chez les adultes autistes, une méta-analyse trouve un sommeil plus perturbé que dans la population générale.",
      'Cognitive behavioural therapy for insomnia (CBT-I) is the first-line treatment for chronic insomnia in adults, according to American and European guidelines. Its internet versions, without a therapist, also work in randomised trials. The sleep diary is its basis, and Refuge uses the main questions of the consensus sleep diary. The advice shown (get up when you cannot sleep, bed for sleep only, fixed wake time) comes from stimulus control, one of the components of CBT-I. Refuge does not offer full CBT-I, hence the moderate level. In autistic adults, a meta-analysis finds more disturbed sleep than in the general population.',
    ),
    references: [
      'Qaseem A, Kansagara D, Forciea MA, Cooke M, Denberg TD. Management of chronic insomnia disorder in adults: a clinical practice guideline from the American College of Physicians. Annals of Internal Medicine. 2016;165(2):125-133.',
      'Riemann D, Espie CA, Altena E, et al. The European Insomnia Guideline: an update on the diagnosis and treatment of insomnia 2023. Journal of Sleep Research. 2023;32(6):e14035.',
      'Zachariae R, Lyby MS, Ritterband LM, O\'Toole MS. Efficacy of internet-delivered cognitive-behavioral therapy for insomnia: a systematic review and meta-analysis of randomized controlled trials. Sleep Medicine Reviews. 2016;30:1-10.',
      'Carney CE, Buysse DJ, Ancoli-Israel S, et al. The consensus sleep diary: standardizing prospective sleep self-monitoring. Sleep. 2012;35(2):287-302.',
      'Morgan B, Nageye F, Masi G, Cortese S. Sleep in adults with autism spectrum disorder: a systematic review and meta-analysis of subjective and objective studies. Sleep Medicine. 2020;65:113-120.',
    ],
  ),
  Evidence(
    id: 'slow_breathing',
    title: Bilingual('Respiration lente', 'Slow breathing'),
    level: EvidenceLevel.moderate,
    summary: Bilingual(
      "Respirer lentement, autour de six cycles par minute, réduit le stress ressenti et l'anxiété sur le moment. Une méta-analyse d'essais randomisés sur les exercices de respiration en général trouve un effet petit à moyen sur le stress. Les essais sont souvent petits et de qualité inégale, et les effets à long terme sont mal connus.",
      'Breathing slowly, around six breaths a minute, reduces felt stress and anxiety in the moment. A meta-analysis of randomised trials of breathing exercises in general finds a small to medium effect on stress. Trials are often small and of uneven quality, and long-term effects are poorly known.',
    ),
    references: [
      'Zaccaro A, Piarulli A, Laurino M, et al. How breath-control can change your life: a systematic review on psycho-physiological correlates of slow breathing. Frontiers in Human Neuroscience. 2018;12:353.',
      'Fincham GW, Strauss C, Montero-Marin J, Cavanagh K. Effect of breathwork on stress and mental health: a meta-analysis of randomised-controlled trials. Scientific Reports. 2023;13:432.',
    ],
  ),
  Evidence(
    id: 'cyclic_sighing',
    title: Bilingual('Soupir cyclique', 'Cyclic sighing'),
    level: EvidenceLevel.limited,
    summary: Bilingual(
      "Un essai randomisé a comparé, sur un mois, 5 minutes par jour de soupir cyclique, deux autres exercices de respiration et de la méditation de pleine conscience. Les exercices de respiration, surtout le soupir cyclique, ont plus amélioré l'humeur que la méditation. C'est un seul essai, mené à distance, sur des volontaires. Le résultat est prometteur mais doit encore être confirmé.",
      'A randomised trial compared, over one month, 5 minutes a day of cyclic sighing, two other breathing exercises and mindfulness meditation. The breathing exercises, especially cyclic sighing, improved mood more than meditation did. It is a single remote trial on volunteers. The result is promising but still needs to be replicated.',
    ),
    references: [
      'Balban MY, Neri E, Kogon MM, et al. Brief structured respiration practices enhance mood and reduce physiological arousal. Cell Reports Medicine. 2023;4(1):100895.',
    ],
  ),
  Evidence(
    id: 'progressive_relaxation',
    title: Bilingual(
      'Relaxation musculaire progressive',
      'Progressive muscle relaxation',
    ),
    level: EvidenceLevel.moderate,
    summary: Bilingual(
      "On contracte un groupe de muscles quelques secondes, puis on le relâche en remarquant la différence, et on passe au groupe suivant. Chez les personnes qui ont un trouble anxieux, une méta-analyse de 16 essais randomisés trouve un effet moyen des thérapies de relaxation sur l'anxiété. Une revue de 2024 consacrée à cette méthode conclut aussi à une baisse du stress, de l'anxiété et de la dépression chez l'adulte, mais une partie des études incluses ne sont pas randomisées. L'effet vient d'une pratique régulière sur plusieurs semaines, pas d'une seule séance. Ces études portent sur la population générale, pas sur les adultes autistes.",
      'You tense a muscle group for a few seconds, then release it while noticing the difference, and move on to the next group. In people with an anxiety disorder, a meta-analysis of 16 randomised trials finds a moderate effect of relaxation therapies on anxiety. A 2024 review of this method also concludes that it lowers stress, anxiety and depression in adults, but some of the included studies are not randomised. The effect comes from regular practice over several weeks, not from a single session. These studies are in the general population, not in autistic adults.',
    ),
    references: [
      'Kim HS, Kim EJ. Effects of relaxation therapy on anxiety disorders: a systematic review and meta-analysis. Archives of Psychiatric Nursing. 2018;32(2):278-284.',
      'Manzoni GM, Pagnini F, Castelnuovo G, Molinari E. Relaxation training for anxiety: a ten-years systematic review with meta-analysis. BMC Psychiatry. 2008;8:41.',
      'Muhammad Khir S, Wan Mohd Yunus WMA, Mahmud N, et al. Efficacy of progressive muscle relaxation in adults for stress, anxiety, and depression: a systematic review. Psychology Research and Behavior Management. 2024;17:345-365.',
      'Bernstein DA, Borkovec TD. Progressive relaxation training: a manual for the helping professions. Champaign (IL): Research Press; 1973.',
    ],
  ),
  Evidence(
    id: 'phq9',
    title: Bilingual('PHQ-9', 'PHQ-9'),
    level: EvidenceLevel.validatedMeasure,
    summary: Bilingual(
      "Questionnaire de 9 questions, validé pour repérer une dépression et suivre son évolution. Un score de 10 ou plus est le seuil le mieux étudié, et une méta-analyse sur données individuelles le trouve bien équilibré entre faux positifs et faux négatifs. Il sert au dépistage, il ne pose pas de diagnostic. Le PHQ-9 est libre d'utilisation.",
      'A 9-question questionnaire validated to screen for depression and track it over time. A score of 10 or more is the best studied cut-off, and an individual participant data meta-analysis finds it well balanced between false positives and false negatives. It screens, it does not diagnose. The PHQ-9 is free to use.',
    ),
    references: [
      'Kroenke K, Spitzer RL, Williams JBW. The PHQ-9: validity of a brief depression severity measure. Journal of General Internal Medicine. 2001;16(9):606-613.',
      'Levis B, Benedetti A, Thombs BD, DEPRESSD Collaboration. Accuracy of Patient Health Questionnaire-9 (PHQ-9) for screening to detect major depression: individual participant data meta-analysis. BMJ. 2019;365:l1476.',
    ],
  ),
  Evidence(
    id: 'gad7',
    title: Bilingual('GAD-7', 'GAD-7'),
    level: EvidenceLevel.validatedMeasure,
    summary: Bilingual(
      "Questionnaire de 7 questions, validé pour repérer un trouble anxieux généralisé et mesurer l'intensité de l'anxiété. Un score de 10 ou plus est le seuil habituel pour en parler à un professionnel. Il repère aussi, moins bien, le trouble panique, l'anxiété sociale et le stress post-traumatique. Il sert au dépistage, il ne pose pas de diagnostic. Le GAD-7 est libre d'utilisation.",
      'A 7-question questionnaire validated to screen for generalised anxiety disorder and measure anxiety severity. A score of 10 or more is the usual cut-off for seeing a professional. It also picks up panic disorder, social anxiety and PTSD, less accurately. It screens, it does not diagnose. The GAD-7 is free to use.',
    ),
    references: [
      'Spitzer RL, Kroenke K, Williams JBW, Löwe B. A brief measure for assessing generalized anxiety disorder: the GAD-7. Archives of Internal Medicine. 2006;166(10):1092-1097.',
      'Plummer F, Manea L, Trepel D, McMillan D. Screening for anxiety disorders with the GAD-7 and GAD-2: a systematic review and diagnostic metaanalysis. General Hospital Psychiatry. 2016;39:24-31.',
      'Kroenke K, Spitzer RL, Williams JBW, Monahan PO, Löwe B. Anxiety disorders in primary care: prevalence, impairment, comorbidity, and detection. Annals of Internal Medicine. 2007;146(5):317-325.',
    ],
  ),
  Evidence(
    id: 'aq10',
    title: Bilingual('AQ-10', 'AQ-10'),
    level: EvidenceLevel.validatedMeasure,
    summary: Bilingual(
      "Version courte en 10 questions de l'Autism-Spectrum Quotient, que la NICE propose aux professionnels d'utiliser (recommandation CG142) pour décider s'il faut proposer un bilan d'autisme à un adulte. Dans l'étude de validation, un score de 6 ou plus repérait 88 % des personnes autistes, avec 91 % de bonnes réponses chez les autres. Mais cette étude comparait des personnes déjà diagnostiquées à des volontaires sans diagnostic. Dans une clinique spécialisée, chez des adultes adressés pour suspicion d'autisme, l'AQ complet (50 questions) prédisait mal le diagnostic final, avec beaucoup de faux positifs et des diagnostics posés sous le seuil. Un score bas n'exclut donc pas l'autisme, et un score haut ne le confirme pas.",
      'The 10-question short form of the Autism-Spectrum Quotient, which NICE suggests professionals consider using (guideline CG142) to decide whether to offer an adult an autism assessment. In the validation study, a score of 6 or more picked up 88% of autistic people, and was correct for 91% of the others. But that study compared people already diagnosed with volunteers without a diagnosis. In a specialist clinic, among adults referred for suspected autism, the full 50-item AQ predicted the final diagnosis poorly, with many false positives and diagnoses below the cut-off. A low score does not rule autism out, and a high score does not confirm it.',
    ),
    references: [
      'Allison C, Auyeung B, Baron-Cohen S. Toward brief "red flags" for autism screening: the Short Autism Spectrum Quotient and the Short Quantitative Checklist in 1,000 cases and 3,000 controls. Journal of the American Academy of Child and Adolescent Psychiatry. 2012;51(2):202-212.',
      'Ashwood KL, Gillan N, Horder J, et al. Predicting the diagnosis of autism in adults using the Autism-Spectrum Quotient (AQ) questionnaire. Psychological Medicine. 2016;46(12):2595-2604.',
      'National Institute for Health and Care Excellence. Autism spectrum disorder in adults: diagnosis and management. Clinical guideline CG142. 2012, updated 2021.',
    ],
  ),
  Evidence(
    id: 'emotion_wheel',
    title: Bilingual('Roue des émotions', 'Emotion wheel'),
    level: EvidenceLevel.limited,
    summary: Bilingual(
      "Mettre un mot sur ce qu'on ressent aide à le réguler. En laboratoire, nommer l'émotion d'un visage diminue la réponse de l'amygdale. Les personnes qui distinguent finement leurs émotions (par exemple « déçu » plutôt que « mal ») les gèrent mieux, d'après les études corrélationnelles. Environ la moitié des personnes autistes ont une alexithymie, c'est-à-dire du mal à reconnaître et décrire leurs émotions. La roue elle-même est un outil pratique proposé en 1982 et n'a pas été testée dans des essais. Partir des sensations du corps quand aucun mot ne vient est une pratique clinique courante, elle non plus pas testée seule.",
      'Putting a word on what you feel helps regulate it. In the lab, naming the emotion on a face reduces the amygdala response. People who tell their emotions apart finely (for example "disappointed" rather than "bad") handle them better, according to correlational studies. About half of autistic people have alexithymia, meaning difficulty recognising and describing their emotions. The wheel itself is a practical tool proposed in 1982 and has not been tested in trials. Starting from body sensations when no word comes is common clinical practice, also not tested on its own.',
    ),
    references: [
      'Lieberman MD, Eisenberger NI, Crockett MJ, Tom SM, Pfeifer JH, Way BM. Putting feelings into words: affect labeling disrupts amygdala activity in response to affective stimuli. Psychological Science. 2007;18(5):421-428.',
      'Kashdan TB, Barrett LF, McKnight PE. Unpacking emotion differentiation: transforming unpleasant experience by perceiving distinctions in negativity. Current Directions in Psychological Science. 2015;24(1):10-16.',
      'Kinnaird E, Stewart C, Tchanturia K. Investigating alexithymia in autism: a systematic review and meta-analysis. European Psychiatry. 2019;55:80-89.',
      'Willcox G. The Feeling Wheel: a tool for expanding awareness of emotions and increasing spontaneity and intimacy. Transactional Analysis Journal. 1982;12(4):274-276.',
    ],
  ),
  Evidence(
    id: 'crisis_log',
    title: Bilingual('Journal des crises', 'Crisis log'),
    level: EvidenceLevel.clinicalConsensus,
    summary: Bilingual(
      "Noter chaque crise avec ce qui l'a précédée, c'est faire une analyse fonctionnelle, c'est-à-dire repérer ce qui déclenche la crise et ce qui l'entretient (fatigue, surcharge sensorielle, changement, douleur...). La NICE la recommande chez l'adulte autiste quand un comportement pose problème. Aucun essai n'a testé un journal tenu seul pour réduire les meltdowns ou les shutdowns. Le calendrier montre aussi les jours sans crise, pour suivre leur fréquence sur plusieurs semaines. C'est un outil pour comprendre ses crises, à montrer à un professionnel si vous êtes suivi(e).",
      'Logging each crisis with what came before it is a functional analysis, that is, finding what triggers the crisis and what keeps it going (tiredness, sensory overload, change, pain...). NICE recommends it for autistic adults when a behaviour is a problem. No trial has tested a self-kept log to reduce meltdowns or shutdowns. The calendar also shows days without a crisis, to follow how often they happen over several weeks. It is a tool to understand your crises, and to show a professional if you have one.',
    ),
    references: [
      'National Institute for Health and Care Excellence. Autism spectrum disorder in adults: diagnosis and management. Clinical guideline CG142, recommendations 1.2.20 and 1.5.3. 2012, updated 2021.',
    ],
  ),
  Evidence(
    id: 'crisis_plan',
    title: Bilingual('Plan de crise', 'Crisis plan'),
    level: EvidenceLevel.clinicalConsensus,
    summary: Bilingual(
      "Les adultes autistes interrogés décrivent le meltdown comme une perte de contrôle, avec des émotions extrêmes et du mal à penser et à se souvenir pendant la crise. Le shutdown ressemble plutôt à un arrêt, où l'on ne peut plus parler ni agir. Réfléchir à ce qu'il faut faire à ce moment-là est donc très difficile, d'où l'idée d'un plan écrit à froid, court, à suivre sans réfléchir. Les conseils habituels (réduire les stimulations, arrêter les demandes, aller dans un endroit calme) viennent de l'expérience clinique et des témoignages. Ils n'ont pas été testés dans des essais.",
      'Autistic adults describe meltdowns as a loss of control, with extreme emotions and trouble thinking and remembering during the crisis. Shutdowns are more like a stop, where you can no longer talk or act. Working out what to do at that moment is very hard, hence a plan written in a calm moment, short, to follow without thinking. The usual advice (reduce stimulation, stop demands, go somewhere quiet) comes from clinical experience and lived accounts. It has not been tested in trials.',
    ),
    references: [
      'Lewis LF, Stevens K. The lived experience of meltdowns for autistic adults. Autism. 2023;27(6):1817-1825.',
      'Paris K, Lodestone A, Houser M, Lewis LF. "Shutdowns are like you\'re stuck on the blue screen of death": a metaphor analysis of autistic shutdowns. Autism in Adulthood. 2026;8(4):687-697.',
      'Phung J, Penner M, Pirlot C, Welch C. What I wish you knew: insights on burnout, inertia, meltdown, and shutdown from autistic youth. Frontiers in Psychology. 2021;12:741421.',
    ],
  ),
  Evidence(
    id: 'self_compassion',
    title: Bilingual('Auto-compassion', 'Self-compassion'),
    level: EvidenceLevel.limited,
    summary: Bilingual(
      "On s'écrit comme on écrirait à un ami qui vient de vivre la même chose. Cette consigne vient des programmes d'auto-compassion et de deux études d'écriture. Dans la première, en laboratoire, des étudiants repensaient à un échec ou à une humiliation. Ceux qui avaient écrit de cette façon se sentaient moins mal juste après que ceux des autres groupes. Dans la seconde, en ligne, des adultes ont écrit chaque soir pendant une semaine une lettre bienveillante sur un événement pénible de la journée. Trois mois après, ils avaient moins de symptômes dépressifs que le groupe témoin, mais quatre participants sur cinq avaient abandonné en route. Pour les programmes complets, une méta-analyse de 27 essais randomisés trouve un effet moyen sur la dépression, l'anxiété et le stress, avec un biais de publication possible. Chez les adultes autistes, qui rapportent moins d'auto-compassion que les autres dans deux enquêtes, un programme en ligne de 5 semaines (ASPAA) a été testé dans une étude pilote sans groupe témoin. Les 39 participants échangeaient chaque semaine avec un chercheur. Leur auto-compassion, leur anxiété et leur dépression se sont améliorées, mais plus de la moitié ont ressenti un retour de flamme (backdraft), c'est-à-dire des émotions pénibles qui remontent pendant les exercices. Aucune étude n'a testé cet exercice seul chez des adultes autistes, ni après un meltdown ou un shutdown.",
      'You write to yourself as you would write to a friend who has just been through the same thing. The instruction comes from self-compassion programmes and from two writing studies. In the first, in a lab, students thought back to a failure or a humiliation. Those who wrote this way felt less bad right afterwards than those in the other groups. In the second, online, adults wrote themselves a kind letter every evening for a week about an upsetting event of the day. Three months later they had fewer depressive symptoms than the control group, but four participants out of five had dropped out along the way. For full programmes, a meta-analysis of 27 randomised trials finds a moderate effect on depression, anxiety and stress, with possible publication bias. In autistic adults, who report less self-compassion than others in two surveys, a 5-week online programme (ASPAA) was tested in a pilot study without a control group. The 39 participants were in contact with a researcher every week. Their self-compassion, anxiety and depression improved, but more than half felt backdraft, that is, painful emotions coming up during the exercises. No study has tested this exercise on its own in autistic adults, or after a meltdown or a shutdown.',
    ),
    references: [
      'Leary MR, Tate EB, Adams CE, Allen AB, Hancock J. Self-compassion and reactions to unpleasant self-relevant events: the implications of treating oneself kindly. Journal of Personality and Social Psychology. 2007;92(5):887-904.',
      'Shapira LB, Mongrain M. The benefits of self-compassion and optimism exercises for individuals vulnerable to depression. The Journal of Positive Psychology. 2010;5(5):377-389.',
      'Ferrari M, Hunt C, Harrysunker A, Abbott MJ, Beath AP, Einstein DA. Self-compassion interventions and psychosocial outcomes: a meta-analysis of RCTs. Mindfulness. 2019;10(8):1455-1473.',
      'Cai RY, Edwards C, Love AM, Brown L, Gibbs V. Self-compassion improves emotion regulation and mental health outcomes: a pilot study of an online self-compassion program for autistic adults. Autism. 2024;28(10):2572-2585.',
      'Edwards C, Gibbs V, Love AMA, Brown L, Cai RY. A qualitative exploration of an autism-specific self-compassion program: the ASPAA. Autism. 2024;28(6):1419-1430.',
      "Cai RY, Galvin J. Self-compassion isn't always easy: helping autistic adults navigate difficult responses to self-compassion practices. Neurodiversity. 2025;3:27546330251334425.",
      'Cai RY, Gibbs V, Love A, Robinson A, Fung L, Brown L. "Self-compassion changed my life": the self-compassion experiences of autistic and non-autistic adults and its relationship with mental health and psychological wellbeing. Journal of Autism and Developmental Disorders. 2023;53(3):1066-1081.',
      'Galvin J, Richards G. The indirect effect of self-compassion in the association between autistic traits and anxiety/depression: a cross-sectional study in autistic and non-autistic adults. Autism. 2023;27(5):1256-1270.',
    ],
  ),
  Evidence(
    id: 'imagined_place',
    title: Bilingual('Lieu sûr imaginé', 'Imagined safe place'),
    level: EvidenceLevel.limited,
    summary: Bilingual(
      "On décrit au calme un lieu, réel ou inventé, où l'on se sent en sécurité, avec chacun de ses sens, puis on s'y rend en pensée quand ça monte. L'exercice vient des thérapies qui préparent au travail sur le trauma. Pour l'imagerie guidée en général, une méta-analyse d'essais randomisés trouve une baisse de l'anxiété et de la dépression chez des patients atteints de maladies physiques, qui écoutaient un enregistrement pendant au moins cinq jours. Les essais sont petits et leurs résultats très variables. Le lieu sûr lui-même n'a été testé que dans deux études en laboratoire. Après un souvenir triste, chez 54 adultes, il a fait remonter l'humeur positive mieux que la rumination, mais pas baisser l'humeur négative. Chez 60 adultes en bonne santé, il a détendu, et le montrer en réalité virtuelle n'a rien ajouté. Des réfugiés traumatisés qui s'entraînaient seuls avec des enregistrements l'ont préféré aux autres exercices, dans une étude sans groupe témoin. Il n'a été étudié ni chez les adultes autistes, ni en pleine crise. Environ 4 % des gens ont peu ou pas d'images mentales, et ils rapportent plus souvent des traits autistiques. Pour eux, l'exercice passe par les sons et le toucher, ce qui n'a pas été testé.",
      'While calm, you describe a place, real or made up, where you feel safe, through each of your senses, then you go there in your mind when things build up. The exercise comes from therapies that prepare people for trauma work. For guided imagery in general, a meta-analysis of randomised trials finds lower anxiety and depression in patients with physical illness who listened to a recording for at least five days. The trials are small and their results vary widely. The safe place itself has only been tested in two lab studies. After a sad memory, in 54 adults, it lifted positive mood more than rumination did, but did not lower negative mood more. In 60 healthy adults it was relaxing, and showing it in virtual reality added nothing. Traumatised refugees who practised alone with recordings preferred it to the other exercises, in a study without a control group. It has not been studied in autistic adults, or during a crisis. About 4% of people have little or no mental imagery, and they report autistic traits more often. For them the exercise goes through sounds and touch, which has not been tested.',
    ),
    references: [
      'Sun Y, Deng Q, Yan X, Liu Z. Effect of audio-recorded guided imagery on psychological distress among medical populations: a systematic review and meta-analysis of randomised controlled trials. Cure & Care. 2025;1(1):100009.',
      'Drujan M, Fallgatter AJ, Batra A, Fuhr K. Imagining a safe place: emotion regulation with detachment intervention. Imagination, Cognition and Personality. 2023;43(1):42-57.',
      'Griessenauer F, Pfannerstill F, Probst T. AI-generated personalized visualization of the safe place in virtual reality vs traditional safe place imagery: randomized controlled trial. JMIR AI. 2026;5:e82647.',
      'Zehetmair C, Nagy E, Leetz C, Cranz A, Kindermann D, Reddemann L, Nikendei C. Self-practice of stabilizing and guided imagery techniques for traumatized refugees via digital audio files: qualitative study. Journal of Medical Internet Research. 2020;22(9):e17906.',
      'Dance CJ, Ipser A, Simner J. The prevalence of aphantasia (imagery weakness) in the general population. Consciousness and Cognition. 2022;97:103243.',
      'Zeman A. Aphantasia and hyperphantasia: exploring imagery vividness extremes. Trends in Cognitive Sciences. 2024;28(5):467-480.',
    ],
  ),
  Evidence(
    id: 'self_messages',
    title: Bilingual('Messages pour soi', 'Messages to oneself'),
    level: EvidenceLevel.limited,
    summary: Bilingual(
      "On prépare à froid ce qu'on aura besoin de se dire pendant une crise, par écrit, avec sa voix ou en vidéo. L'idée vient des cartes d'adaptation (coping cards) de la thérapie cognitive, où l'on note des pensées de rechange à relire quand ça monte, et des plans de crise qui les reprennent. Dans un essai randomisé auprès de 97 soldats américains à risque suicidaire, un plan de crise écrit avec un clinicien a réduit les tentatives de suicide sur six mois par rapport à un simple engagement à rester en sécurité. Dans un autre, auprès de 118 vétérans, une application où l'on range ses propres messages, photos, vidéos et exercices (Virtual Hope Box) a renforcé le sentiment de pouvoir faire face aux émotions pénibles, comparée à des documents papier, sans différence nette sur les idées suicidaires. Ces deux essais testaient des outils complets, mis en place avec un soignant. Les messages à soi-même, seuls, n'ont été testés ni chez des adultes autistes, ni contre la rumination. Les rejouer en boucle pour se rassurer peut au contraire entretenir l'anxiété, comme le montrent les travaux sur la recherche de réassurance.",
      'On a calm day you prepare what you will need to tell yourself during a crisis, in writing, with your voice or on video. The idea comes from the coping cards of cognitive therapy, where you note alternative thoughts to read again when things build up, and from the crisis plans that include them. In a randomised trial of 97 US soldiers at risk of suicide, a crisis plan written with a clinician reduced suicide attempts over six months compared with a simple commitment to stay safe. In another, of 118 veterans, an app where you keep your own messages, photos, videos and exercises (Virtual Hope Box) increased the sense of being able to cope with painful emotions compared with printed material, with no clear difference in suicidal thoughts. Both trials tested complete tools, set up with a clinician. Messages to oneself on their own have not been tested in autistic adults, or against rumination. Replaying them again and again for reassurance can instead keep anxiety going, as research on reassurance seeking shows.',
    ),
    references: [
      'Wenzel A, Brown GK, Beck AT. Cognitive therapy for suicidal patients: scientific and clinical applications. Washington, DC: American Psychological Association; 2009.',
      'Bryan CJ, Mintz J, Clemans TA, et al. Effect of crisis response planning vs. contracts for safety on suicide risk in U.S. Army soldiers: a randomized clinical trial. Journal of Affective Disorders. 2017;212:64-72.',
      'Bush NE, Smolenski DJ, Denneson LM, Williams HB, Thomas EK, Dobscha SK. A Virtual Hope Box: randomized controlled trial of a smartphone app for emotional regulation and coping with distress. Psychiatric Services. 2017;68(4):330-336.',
      'Parrish CL, Radomsky AS. Why do people seek reassurance and check repeatedly? An investigation of factors involved in compulsive behavior in OCD and depression. Journal of Anxiety Disorders. 2010;24(2):211-222.',
      'Kobori O, Salkovskis PM. Patterns of reassurance seeking and reassurance-related behaviours in OCD and anxiety disorders. Behavioural and Cognitive Psychotherapy. 2013;41(1):1-23.',
    ],
  ),
  Evidence(
    id: 'ambient_sounds',
    title: Bilingual("Sons d'ambiance", 'Ambient sounds'),
    level: EvidenceLevel.limited,
    summary: Bilingual(
      "Une méta-analyse trouve que les sons de nature (eau, oiseaux) réduisent le stress et l'agacement (effet moyen) et améliorent l'humeur, avec des résultats très variables d'une étude à l'autre. Ce sont surtout de petites études en laboratoire, sur l'effet immédiat, par exemple récupérer plus vite après un stress. Pour le feu de bois, un seul article (trois études, 226 adultes) a mesuré une baisse de la tension devant une vidéo de feu avec le son. Pour dormir, une revue systématique juge les preuves sur le bruit de fond de très faible qualité. Couvrir les bruits imprévisibles par un son régulier, en cas de surcharge sensorielle, est une pratique répandue chez les personnes autistes, mais elle n'a presque pas été étudiée. Enregistrements de Joseph Sardin, BigSoundBank.com, sous licence CC0.",
      'A meta-analysis finds that natural sounds (water, birds) reduce stress and annoyance (medium effect) and improve mood, with results that vary widely between studies. Most studies are small lab studies of the immediate effect, such as recovering faster after stress. For a wood fire, a single paper (three studies, 226 adults) found lower blood pressure in front of a fire video with sound. For sleep, a systematic review rates the evidence on background noise as very low quality. Masking unpredictable noise with a steady sound during sensory overload is common among autistic people but has barely been studied. Recordings by Joseph Sardin, BigSoundBank.com, CC0 licence.',
    ),
    references: [
      'Buxton RT, Pearson AL, Allou C, Fristrup K, Wittemyer G. A synthesis of health benefits of natural sounds and their distribution in national parks. PNAS. 2021;118(14):e2013097118.',
      'Alvarsson JJ, Wiens S, Nilsson ME. Stress recovery during exposure to nature sound and environmental noise. International Journal of Environmental Research and Public Health. 2010;7(3):1036-1046.',
      'Lynn CD. Hearth and campfire influences on arterial blood pressure: defraying the costs of the social brain through fireside relaxation. Evolutionary Psychology. 2014;12(5):983-1003.',
      'Riedy SM, Smith MG, Rocha S, Basner M. Noise as a sleep aid: a systematic review. Sleep Medicine Reviews. 2021;55:101385.',
    ],
  ),
];

const appsEvidence = Evidence(
  id: 'apps',
  title: Bilingual('Les applications en général', 'Apps in general'),
  level: EvidenceLevel.moderate,
  summary: Bilingual(
    "Les essais randomisés d'applications de santé mentale trouvent en moyenne des effets petits à modérés sur la dépression et l'anxiété, avec beaucoup d'abandons. Une application aide surtout en complément d'un suivi, pas à sa place.",
    'Randomised trials of mental health apps find small to moderate effects on depression and anxiety on average, with many dropouts. An app helps most alongside care, not instead of it.',
  ),
  references: [
    'Linardon J, Cuijpers P, Carlbring P, Messer M, Fuller-Tyszkiewicz M. The efficacy of app-supported smartphone interventions for mental health problems: a meta-analysis of randomized controlled trials. World Psychiatry. 2019;18(3):325-336.',
    'Torous J, Lipschitz J, Ng M, Firth J. Dropout rates in clinical trials of smartphone apps for depressive symptoms: a systematic review and meta-analysis. Journal of Affective Disorders. 2020;263:413-419.',
  ],
);

const excluded = [
  Excluded(
    title: Bilingual('Fenêtre de tolérance', 'Window of tolerance'),
    reason: Bilingual(
      "Modèle clinique proposé par Dan Siegel en 1999. Il aide à expliquer l'hyper et l'hypo-activation, mais il n'a jamais été testé comme méthode pour choisir un exercice.",
      'A clinical model proposed by Dan Siegel in 1999. It helps explain hyper- and hypo-arousal, but it has never been tested as a way to choose an exercise.',
    ),
  ),
  Excluded(
    title: Bilingual('Théorie polyvagale', 'Polyvagal theory'),
    reason: Bilingual(
      'Très citée dans les applications de régulation émotionnelle, mais ses bases physiologiques sont contestées par les spécialistes du nerf vague.',
      'Often cited by emotion regulation apps, but its physiological premises are disputed by vagus nerve researchers.',
    ),
    references: [
      'Grossman P. Fundamental challenges and likely refutations of the five basic premises of the polyvagal theory. Biological Psychology. 2023;180:108589.',
    ],
  ),
  Excluded(
    title: Bilingual('Ancrage « 5-4-3-2-1 »', '"5-4-3-2-1" grounding'),
    reason: Bilingual(
      'Très utilisé en thérapie, mais presque pas étudié seul.',
      'Widely used in therapy, but barely studied on its own.',
    ),
  ),
  Excluded(
    title: Bilingual('Affirmations positives', 'Positive affirmations'),
    reason: Bilingual(
      "Chez les personnes qui ont une faible estime d'elles-mêmes, se répéter « je suis quelqu'un de bien » a fait baisser l'humeur dans une étude expérimentale.",
      'In people with low self-esteem, repeating "I am a lovable person" lowered mood in an experimental study.',
    ),
    references: [
      'Wood JV, Perunovic WQE, Lee JW. Positive self-statements: power for some, peril for others. Psychological Science. 2009;20(7):860-866.',
    ],
  ),
  Excluded(
    title: Bilingual(
      'Méditation de pleine conscience',
      'Mindfulness meditation',
    ),
    reason: Bilingual(
      "Pas encore incluse. Les preuves les plus solides portent sur des programmes de 8 semaines en groupe (MBSR, MBCT), qu'une application ne reproduit pas.",
      'Not included yet. The strongest evidence is for 8-week group programmes (MBSR, MBCT), which an app does not reproduce.',
    ),
    references: [
      'Goldberg SB, Tucker RP, Greene PA, et al. Mindfulness-based interventions for psychiatric disorders: a systematic review and meta-analysis. Clinical Psychology Review. 2018;59:52-60.',
    ],
  ),
  Excluded(
    title: Bilingual(
      'Entraînement intéroceptif (ADIE)',
      'Interoceptive training (ADIE)',
    ),
    reason: Bilingual(
      "Dans un essai randomisé chez 121 adultes autistes, cet entraînement a fait un peu baisser l'anxiété trois mois après (d = 0,30), mais la moitié des participants n'ont pas fait l'évaluation finale, et ce résultat d'un seul essai reste à confirmer. À chaque exercice, on compare les battements de cœur que l'on croit sentir au vrai nombre, mesuré pendant l'exercice, lors de séances menées par des chercheurs. Refuge n'a pas de capteur de pouls fiable pour donner ce retour.",
      'In a randomised trial of 121 autistic adults, this training lowered anxiety slightly three months later (d = 0.30), but half of the participants missed the final assessment, and this single-trial result still needs confirming. In each exercise, you compare the heartbeats you think you feel with the real count, measured during the exercise, in sessions run by researchers. Refuge has no reliable pulse sensor to give that feedback.',
    ),
    references: [
      'Quadt L, Garfinkel SN, Mulcahy JS, et al. Interoceptive training to target anxiety in autistic adults (ADIE): a single-center, superiority randomized controlled trial. EClinicalMedicine. 2021;39:101042.',
    ],
  ),
  Excluded(
    title: Bilingual('EMDR', 'EMDR'),
    reason: Bilingual(
      "Recommandé contre le trouble de stress post-traumatique, avec une efficacité proche de la thérapie cognitive et comportementale centrée sur le trauma. Ces résultats viennent de séances menées par un thérapeute formé, qui prépare la personne et arrête la séance si elle se sent submergée ou dissocie. Aucun essai n'a évalué l'EMDR pratiqué seul, et les mouvements oculaires apportent peu par rapport à l'exposition au souvenir. Pour un trauma, il faut voir un praticien formé.",
      'Recommended for post-traumatic stress disorder, with an effect close to trauma-focused cognitive behavioural therapy. These results come from sessions run by a trained therapist, who prepares the person and stops the session if they feel overwhelmed or dissociate. No trial has tested EMDR done alone, and the eye movements add little to exposure to the memory. For trauma, see a trained practitioner.',
    ),
    references: [
      'Bisson JI, Roberts NP, Andrew M, Cooper R, Lewis C. Psychological therapies for chronic post-traumatic stress disorder (PTSD) in adults. Cochrane Database of Systematic Reviews. 2013;(12):CD003388.',
      'National Institute for Health and Care Excellence. Post-traumatic stress disorder. NICE guideline NG116. 2018.',
      'Davidson PR, Parker KCH. Eye movement desensitization and reprocessing (EMDR): a meta-analysis. Journal of Consulting and Clinical Psychology. 2001;69(2):305-316.',
    ],
  ),
];

Evidence evidenceById(String id) =>
    [...evidence, appsEvidence].firstWhere((e) => e.id == id);
