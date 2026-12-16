// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Refuge';

  @override
  String get navBreathe => 'Apaiser';

  @override
  String get navMeasure => 'Mesurer';

  @override
  String get navActivities => 'Activités';

  @override
  String get navThoughts => 'Pensées';

  @override
  String get getHelp => 'Aide';

  @override
  String get start => 'Commencer';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get unsavedQuestion =>
      'Quitter sans enregistrer ? Ce que vous venez de saisir sera perdu.';

  @override
  String get stay => 'Rester';

  @override
  String get leave => 'Quitter';

  @override
  String get done => 'Terminé';

  @override
  String get history => 'Historique';

  @override
  String get none => 'Aucun';

  @override
  String storageError(String error) {
    return 'Impossible de lire les données enregistrées : $error';
  }

  @override
  String get evidenceStrong => 'Preuves solides';

  @override
  String get evidenceModerate => 'Preuves modérées';

  @override
  String get evidenceLimited => 'Preuves limitées';

  @override
  String get evidenceMeasure => 'Questionnaire validé';

  @override
  String get breatheIntro =>
      'Trois exercices pour faire baisser le stress sur le moment. Notez votre stress avant et après. Au fil des séances, vous verrez ce que l\'exercice change pour vous.';

  @override
  String get noBreathingYet => 'Aucune séance pour l\'instant.';

  @override
  String breathingAverage(String change, int count) {
    return 'Votre stress change en moyenne de $change points sur $count séances.';
  }

  @override
  String get breathingAverageNote =>
      'C\'est votre ressenti juste après l\'exercice. Ça ne dit rien d\'un effet durable.';

  @override
  String stressChange(int before, int after) {
    return '$before → $after';
  }

  @override
  String get stressNow => 'Votre niveau de stress maintenant';

  @override
  String get stressLow => 'Aucun stress';

  @override
  String get stressHigh => 'Le pire possible';

  @override
  String sessionDone(int minutes, int seconds) {
    return 'Séance terminée : $minutes min $seconds s.';
  }

  @override
  String get breatheIn => 'Inspirez';

  @override
  String get breatheInAgain => 'Encore un peu';

  @override
  String get breatheOut => 'Expirez lentement';

  @override
  String get breathingViewCircle => 'Cercle';

  @override
  String get breathingViewWave => 'Courbe';

  @override
  String get voiceCues => 'Guidage vocal';

  @override
  String get voiceCuesHint =>
      'Une voix explique l\'exercice puis dit quoi faire à chaque étape, pour le faire les yeux fermés. Pensez au volume, ou à des écouteurs.';

  @override
  String get listenToInstructions => 'Écoutez la consigne';

  @override
  String get skipInstructions => 'Passer la consigne';

  @override
  String get vibrateCues => 'Vibrer à chaque changement';

  @override
  String get vibrateCuesBreathing =>
      'Une vibration pour inspirer, deux pour expirer, pour suivre sans regarder l\'écran. Dépend du réglage de retour tactile du téléphone.';

  @override
  String get vibrateCuesRelaxation =>
      'Une vibration pour contracter, deux pour relâcher, pour suivre sans regarder l\'écran. Dépend du réglage de retour tactile du téléphone.';

  @override
  String get stillGuideNote =>
      'Les animations sont désactivées sur cet appareil. L\'écran affiche la consigne et un décompte, sans cercle ni courbe en mouvement.';

  @override
  String timeLeft(String time) {
    return 'Reste $time';
  }

  @override
  String get finishNow => 'Arrêter';

  @override
  String get measureIntro =>
      'Des questionnaires validés, utilisés par les médecins. Le PHQ-9 et le GAD-7 suivent l\'humeur et l\'anxiété sur les deux dernières semaines, donc inutile de les remplir plus souvent. L\'AQ-10 aide à savoir s\'il faut demander un bilan pour l\'autisme. Il se passe une seule fois.';

  @override
  String lastScore(String score, String date) {
    return 'Dernier score : $score ($date)';
  }

  @override
  String latestScores(String scores) {
    return 'Derniers scores, du plus ancien au plus récent : $scores';
  }

  @override
  String retakeFrom(String date) {
    return 'Vous pourrez le refaire à partir du $date.';
  }

  @override
  String get fillIn => 'Remplir';

  @override
  String historyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get deleteResultQuestion => 'Supprimer ce résultat ?';

  @override
  String get seeResult => 'Voir le résultat';

  @override
  String severity(String band) {
    return 'Niveau $band';
  }

  @override
  String aboveThreshold(int threshold) {
    return 'Votre score est de $threshold ou plus. C\'est le seuil à partir duquel on conseille d\'en parler à un médecin ou à un psychologue.';
  }

  @override
  String belowThreshold(int threshold) {
    return 'Votre score est sous $threshold, le seuil habituel pour consulter. Si vous allez mal malgré tout, votre ressenti compte plus que ce chiffre. Parlez-en.';
  }

  @override
  String get screeningNotDiagnosis =>
      'Ce questionnaire sert au dépistage et au suivi. Il ne pose pas de diagnostic, seul un professionnel peut le faire.';

  @override
  String get safetyMessage =>
      'Vous avez indiqué avoir pensé à la mort ou à vous faire du mal. Vous n\'êtes pas seul(e). Le 3114 répond 24 h/24, gratuitement, et vous pouvez aussi l\'appeler juste pour en parler.';

  @override
  String get planActivity => 'Planifier';

  @override
  String get activitiesIntro =>
      'Quand le moral baisse, on fait moins de choses, et faire moins de choses fait baisser le moral. Pour casser ce cercle, planifiez de petites activités qui font plaisir ou qui donnent un sentiment d\'avoir accompli quelque chose. Faites-les même sans envie, puis notez ce qu\'elles vous ont apporté.';

  @override
  String get whatHelped => 'Ce qui vous fait du bien';

  @override
  String get whatHelpedHint => 'Les activités les mieux notées, à replanifier.';

  @override
  String pleasureMastery(int pleasure, int mastery) {
    return 'plaisir $pleasure, accomplissement $mastery';
  }

  @override
  String get planned => 'À faire';

  @override
  String get nothingPlanned =>
      'Rien de prévu. Commencez petit, par exemple une marche de 10 minutes, un appel à quelqu\'un ou un tiroir à ranger.';

  @override
  String plannedLate(String date) {
    return 'Prévu le $date';
  }

  @override
  String get markDone => 'C\'est fait';

  @override
  String get doneActivities => 'Faites';

  @override
  String get activityTitle => 'Activité';

  @override
  String get activityTitleHint =>
      'Quelque chose de précis et faisable, par exemple « marcher 10 minutes après le déjeuner ».';

  @override
  String get pleasure => 'Plaisir';

  @override
  String get pleasureHigh => 'Très agréable';

  @override
  String get mastery => 'Accomplissement';

  @override
  String get masteryHigh => 'Très fier(e) de l\'avoir fait';

  @override
  String get newThoughtRecord => 'Nouvelle fiche';

  @override
  String get thoughtsIntro =>
      'Une émotion forte vient souvent avec une pensée automatique, qu\'on prend pour un fait sans la vérifier. La fiche aide à la repérer, à la confronter aux faits et à trouver une pensée plus juste. Le but est d\'arriver à une pensée exacte, même si elle n\'est pas positive.';

  @override
  String get noThoughtRecordYet => 'Aucune fiche pour l\'instant.';

  @override
  String get thoughtRecord => 'Fiche de pensées';

  @override
  String get deleteThoughtRecordQuestion => 'Supprimer cette fiche ?';

  @override
  String get stepWhatHappened => '1. Ce qui s\'est passé';

  @override
  String get stepExamine => '2. Examiner la pensée';

  @override
  String get situation => 'Situation';

  @override
  String get situationHint =>
      'Où, quand, avec qui. Les faits, comme une caméra les aurait filmés.';

  @override
  String get emotion => 'Émotion';

  @override
  String get emotionHint =>
      'Un mot, par exemple tristesse, colère, peur, honte, culpabilité…';

  @override
  String get intensity => 'Intensité de l\'émotion';

  @override
  String get intensityHigh => 'La plus forte possible';

  @override
  String get automaticThought => 'Pensée automatique';

  @override
  String get automaticThoughtHint =>
      'Ce qui vous est passé par la tête à ce moment-là, mot pour mot si possible.';

  @override
  String get evidenceFor => 'Ce qui va dans le sens de cette pensée';

  @override
  String get evidenceForHint => 'Des faits, pas des impressions.';

  @override
  String get evidenceAgainst => 'Ce qui ne colle pas avec cette pensée';

  @override
  String get evidenceAgainstHint =>
      'Y a-t-il d\'autres explications ? Que diriez-vous à un ami qui penserait ça ?';

  @override
  String get balancedThought => 'Pensée plus juste';

  @override
  String get balancedThoughtHint =>
      'Une pensée qui tient compte de tous les faits. Elle n\'a pas besoin d\'être positive.';

  @override
  String get intensityNow => 'Intensité de l\'émotion maintenant';

  @override
  String get sourcesIntro =>
      'Refuge ne propose que des outils étudiés dans des travaux publiés dans des revues à comité de lecture. Pour chacun, cette page dit ce que montrent les études et quelles sont leurs limites. Quand un outil repose sur une recommandation clinique sans essai, c\'est indiqué.';

  @override
  String get notMedicalDevice =>
      'Refuge n\'est pas un dispositif médical et ne remplace pas un suivi. Vos données restent sur cet appareil, dans une base chiffrée dont la clé est gardée par le trousseau du système.';

  @override
  String get notMedicalDeviceWeb =>
      'Refuge n\'est pas un dispositif médical et ne remplace pas un suivi. Dans la version web, vos données restent dans ce navigateur, sans chiffrement : utilisez-la pour essayer, pas pour vos vraies données.';

  @override
  String get trialNotice =>
      'Version d\'essai. Vos données restent dans ce navigateur, sans chiffrement. Ne l\'utilisez pas pour vos vraies données.';

  @override
  String get trialGetApp => 'Installer l\'application';

  @override
  String get inTheApp => 'Dans l\'application';

  @override
  String get leftOut => 'Laissé de côté';

  @override
  String get leftOutIntro =>
      'Ces approches sont courantes dans les applications de bien-être. Elles ne sont pas dans Refuge faute de preuves suffisantes.';

  @override
  String get helpIntro =>
      'Si vous pensez au suicide, si vous êtes en danger ou si quelqu\'un l\'est, appelez maintenant.';

  @override
  String callNumber(String number) {
    return 'Appeler le $number';
  }

  @override
  String textNumber(String number) {
    return 'Écrire au $number';
  }

  @override
  String get allHelpLines => 'Tous les numéros';

  @override
  String get helpAbroad =>
      'Numéros valables en France. Le 112 marche dans toute l\'Union européenne.';

  @override
  String get navCrisis => 'Journal';

  @override
  String get evidenceConsensus => 'Recommandé, sans essai';

  @override
  String get logCrisis => 'Noter une crise';

  @override
  String get crisisPlan => 'Plan de crise';

  @override
  String get crisisPlanEmpty =>
      'Écrivez-le maintenant, à froid. Pendant un meltdown ou un shutdown, on ne peut plus réfléchir à ce qu\'il faut faire.';

  @override
  String get crisisPlanReady =>
      'Il s\'ouvre aussi en un geste avec le bouclier en haut de l\'écran.';

  @override
  String get openPlan => 'Ouvrir';

  @override
  String get writePlan => 'Écrire mon plan';

  @override
  String get editPlan => 'Modifier';

  @override
  String get crisisIntro =>
      'Après une crise, quand vous êtes reposé(e), notez ce qui l\'a précédée. Au fil des crises, les déclencheurs qui reviennent deviennent visibles, et vous pouvez agir avant que ça déborde, par exemple en prévoyant des pauses, en réduisant le bruit ou en refusant une sortie un jour de fatigue.';

  @override
  String get patterns => 'Ce qui revient';

  @override
  String crisisCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '1 fois',
    );
    return '$_temp0';
  }

  @override
  String averageLoad(String load, String fatigue) {
    return 'Avant une crise, charge sensorielle moyenne $load/10, fatigue moyenne $fatigue/10.';
  }

  @override
  String get patternsNote =>
      'Ces pistes ne prouvent aucune cause, mais elles sont utiles à montrer à un professionnel.';

  @override
  String get noCrisisYet => 'Aucune crise notée.';

  @override
  String get crisisEntry => 'Crise';

  @override
  String get deleteCrisisQuestion => 'Supprimer cette crise ?';

  @override
  String get deleteSleepQuestion => 'Supprimer cette nuit ?';

  @override
  String deleteActivityQuestion(String title) {
    return 'Supprimer « $title » ?';
  }

  @override
  String get crisisEntryHint =>
      'Remplissez quand vous êtes reposé(e), pas pendant la crise. Rien n\'est obligatoire : notez ce qui vous revient.';

  @override
  String get whatKind => 'Type de crise';

  @override
  String get whatCameBefore => 'Ce qu\'il y avait avant';

  @override
  String get sensoryLoad => 'Charge sensorielle avant la crise';

  @override
  String get sensoryLoadHigh => 'Saturation complète';

  @override
  String get fatigue => 'Fatigue avant la crise';

  @override
  String get fatigueHigh => 'Épuisement';

  @override
  String get crisisSituationHint => 'Où, quand, ce que vous faisiez.';

  @override
  String get warningSigns => 'Signes avant-coureurs';

  @override
  String get warningSignsHint =>
      'Ce que vous avez senti ou fait juste avant, par exemple irritabilité, besoin de fuir, sons trop forts, mots qui ne viennent plus...';

  @override
  String get crisisHelped => 'Ce qui a aidé';

  @override
  String get crisisHelpedHint => 'Ce qui a raccourci ou adouci la crise.';

  @override
  String get madeWorse => 'Ce qui a empiré';

  @override
  String get madeWorseHint =>
      'Ce qu\'on vous a dit ou fait, ce que vous avez essayé et qui n\'a pas marché.';

  @override
  String get close => 'Fermer';

  @override
  String get planDoNow => 'Ce que je fais maintenant';

  @override
  String get planGoTo => 'Où je vais';

  @override
  String get showMessage => 'Montrer mon message';

  @override
  String textContact(String name) {
    return 'Écrire à $name';
  }

  @override
  String get planSigns => 'Mes signes que ça monte';

  @override
  String get planAskOthers => 'Ce que je demande aux autres';

  @override
  String get planEditIntro =>
      'Écrivez court, avec des mots simples, car vous lirez ce plan à un moment où réfléchir est difficile. Une action par ligne. Pendant la crise, l\'écran s\'affiche en sombre, en gros caractères, sans animation.';

  @override
  String get planDoNowHint =>
      'Par exemple, mettre le casque antibruit, m\'allonger dans le noir, me couvrir avec la couverture lestée, ne pas parler.';

  @override
  String get planGoToHint =>
      'Un endroit calme et sombre où vous pouvez rester seul(e).';

  @override
  String get planSignsHint =>
      'Pour les repérer à temps et partir avant que ça déborde.';

  @override
  String get planAskOthersHint =>
      'Par exemple, ne pas me toucher, ne pas me poser de questions, baisser la lumière, attendre que je revienne.';

  @override
  String get planMessage => 'Message à montrer';

  @override
  String get planMessageHint =>
      'S\'affiche en grand pour quelqu\'un qui est avec vous, par exemple : « Je suis autiste et en surcharge. Je ne peux pas parler. Laissez-moi 20 minutes au calme, je vais bien. »';

  @override
  String get planContactName => 'Personne à prévenir';

  @override
  String get planContactNameHint => 'Quelqu\'un qui sait quoi faire.';

  @override
  String get planContactPhone => 'Son numéro';

  @override
  String get planContactPhoneHint =>
      'Le plan propose de lui écrire par SMS, sans devoir parler.';

  @override
  String get about => 'À propos';

  @override
  String get ambientSounds => 'Sons d\'ambiance';

  @override
  String get soundsIntro =>
      'Des sons de nature pour se poser, ou pour couvrir les bruits autour de soi avec un casque.';

  @override
  String get soundTimer => 'Arrêt automatique';

  @override
  String get noTimer => 'Jamais';

  @override
  String minutes(int minutes) {
    return '$minutes min';
  }

  @override
  String stopsAt(String time) {
    return 'S\'arrête à $time, en baissant doucement.';
  }

  @override
  String get breathingHistory => 'Séances';

  @override
  String get reminders => 'Rappels';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get remindersIntro =>
      'Les notifications affichent seulement un rappel neutre, sans rien de personnel.';

  @override
  String get activityReminder => 'Activité du jour';

  @override
  String get activityReminderHint =>
      'Un rappel chaque jour pour prévoir ou noter une activité.';

  @override
  String get checkInReminder => 'Refaire le point';

  @override
  String get checkInReminderHint =>
      'Un rappel deux semaines après votre dernier PHQ-9 ou GAD-7, puis une fois par semaine tant que vous ne l\'avez pas refait.';

  @override
  String reminderTime(String time) {
    return 'Heure : $time';
  }

  @override
  String nextReminder(String date) {
    return 'Prochain rappel le $date';
  }

  @override
  String get notificationsDenied =>
      'Les notifications sont bloquées. Autorisez-les pour Refuge dans les réglages du téléphone.';

  @override
  String get reminderChannel => 'Rappels';

  @override
  String get activityNotification =>
      'Avez-vous prévu une activité aujourd\'hui ?';

  @override
  String get checkInNotification =>
      'Cela fait deux semaines. Vous pouvez refaire le point.';

  @override
  String get backupIntro =>
      'Vos données restent sur ce téléphone. Si vous désinstallez Refuge ou si vous changez de téléphone, elles sont perdues. Une sauvegarde les copie dans un fichier protégé par un mot de passe, que vous rangez où vous voulez.';

  @override
  String get createBackup => 'Créer une sauvegarde';

  @override
  String get restoreBackup => 'Restaurer une sauvegarde';

  @override
  String get backupPassword => 'Mot de passe';

  @override
  String get backupPasswordConfirm => 'Le même mot de passe';

  @override
  String get backupPasswordHint =>
      '8 caractères minimum. Sans lui, personne ne peut lire le fichier, vous non plus.';

  @override
  String get passwordTooShort => '8 caractères minimum';

  @override
  String get passwordMismatch => 'Les deux mots de passe ne sont pas les mêmes';

  @override
  String get backupWorking =>
      'Chiffrement en cours, cela prend quelques secondes.';

  @override
  String get backupSaved => 'Sauvegarde enregistrée.';

  @override
  String get restoreWarning =>
      'Les données du fichier vont remplacer toutes celles qui sont dans Refuge.';

  @override
  String get restore => 'Restaurer';

  @override
  String get restoreDone => 'Données restaurées.';

  @override
  String get wrongPassword => 'Mot de passe incorrect.';

  @override
  String get invalidBackup => 'Ce fichier n\'est pas une sauvegarde Refuge.';

  @override
  String get recoveryTitle => 'Refuge n\'arrive pas à ouvrir vos données';

  @override
  String get recoveryKeyUnreadable =>
      'Le trousseau du système, qui garde la clé de chiffrement, ne répond pas. Vos données n\'ont pas été modifiées. Réessayez, et redémarrez l\'appareil si cela continue.';

  @override
  String get recoveryKeyLost =>
      'La clé de chiffrement n\'est plus dans le trousseau du système. Sans elle, les données enregistrées ici ne peuvent plus être lues.';

  @override
  String get recoveryUnreadable =>
      'Le fichier de données est illisible. Il est abîmé, ou sa clé de chiffrement a changé.';

  @override
  String get recoveryOptions =>
      'Vous pouvez restaurer un fichier de sauvegarde, ou repartir de zéro. Dans les deux cas, le fichier actuel reste sur l\'appareil, mis de côté.';

  @override
  String get retry => 'Réessayer';

  @override
  String get startOver => 'Repartir de zéro';

  @override
  String get startOverQuestion =>
      'Refuge repartira sans aucune donnée. Le fichier actuel sera mis de côté et Refuge ne s\'en servira plus.';

  @override
  String get startOverKeyWarning =>
      'Si le trousseau ne répond toujours pas, la clé de chiffrement sera effacée et les données actuelles ne pourront plus jamais être lues.';

  @override
  String recoveryDetail(String error) {
    return 'Détail technique : $error';
  }

  @override
  String get calendar => 'Calendrier';

  @override
  String get calendarHint =>
      'Notez aussi les jours sans crise, d\'un geste. Sur plusieurs semaines, vous voyez combien de crises il y a vraiment, et si ça s\'améliore.';

  @override
  String get todayQuestion => 'Et aujourd\'hui ?';

  @override
  String get markGood => 'Ça va';

  @override
  String get markHard => 'Difficile';

  @override
  String get markCrisis => 'Une crise';

  @override
  String get legendGood => 'Ça allait';

  @override
  String get legendHard => 'Difficile, sans crise';

  @override
  String get legendCrisis => 'Crises';

  @override
  String get clearDay => 'Effacer ce jour';

  @override
  String get findWords => 'Trouver le mot avec la roue';

  @override
  String get whatYouFelt => 'Ce que vous ressentiez';

  @override
  String get wheelPickFamily =>
      'Quelle famille d\'émotions est la plus proche de ce que vous ressentez ? Si vous hésitez, choisissez au hasard, vous pourrez revenir en arrière.';

  @override
  String get wheelPickWord =>
      'Quel mot colle le mieux ? Vous pouvez en choisir plusieurs, dans plusieurs familles. Le centre garde le mot général.';

  @override
  String get allEmotions => 'Toutes les émotions';

  @override
  String get noWordBody => 'Pas de mot ? Partez du corps';

  @override
  String get noWordBodyHint =>
      'Mettre un nom sur une émotion est difficile pour beaucoup de personnes autistes. Noter ce que le corps ressent est déjà une information utile.';

  @override
  String get sleep => 'Sommeil';

  @override
  String get lastNight => 'Cette nuit';

  @override
  String get logNight => 'Noter ma nuit';

  @override
  String get sleepDiary => 'Journal du sommeil';

  @override
  String get sleepEntryHint =>
      'À remplir le matin, de mémoire. Des estimations suffisent, inutile de regarder l\'heure pendant la nuit.';

  @override
  String nightEndingOn(String date) {
    return 'Nuit qui se termine le $date';
  }

  @override
  String get bedAndWake => 'Coucher et lever';

  @override
  String get wentToBed => 'Couché(e) à';

  @override
  String get gotUp => 'Levé(e) à';

  @override
  String timeInBed(String duration) {
    return '$duration au lit';
  }

  @override
  String get timeToFallAsleep => 'Temps pour vous endormir';

  @override
  String get latencyUnder10 => 'Moins de 10 min';

  @override
  String get latency10to20 => '10 à 20 min';

  @override
  String get latency20to40 => '20 à 40 min';

  @override
  String get latency40to60 => '40 min à 1 h';

  @override
  String get latency60to90 => '1 h à 1 h 30';

  @override
  String get latencyOver90 => 'Plus de 1 h 30';

  @override
  String get nightAwakenings => 'Réveils pendant la nuit';

  @override
  String get threeOrMore => '3 ou plus';

  @override
  String get sleepQuality => 'Qualité de la nuit';

  @override
  String get sleepQualityLow => 'Très mauvaise';

  @override
  String get sleepQualityHigh => 'Très bonne';

  @override
  String nightLine(String bed, String wake, String asleep, int quality) {
    return '$bed à $wake, environ $asleep de sommeil, qualité $quality/10';
  }

  @override
  String get sleepIntro =>
      'Noter ses nuits pendant deux semaines est la première étape de la thérapie cognitive et comportementale de l\'insomnie (TCC-I), le traitement recommandé en premier contre l\'insomnie chronique. Le journal montre vos vrais horaires, qui sont souvent différents de l\'impression qu\'on en a.';

  @override
  String lastTwoWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count dernières nuits notées',
      one: 'La dernière nuit notée',
    );
    return '$_temp0';
  }

  @override
  String sleepAverages(String inBed, String asleep, String quality) {
    return 'En moyenne $inBed au lit, environ $asleep de sommeil, qualité $quality/10.';
  }

  @override
  String slowNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuits',
      one: '1 nuit',
    );
    return '$_temp0 avec plus de 20 minutes pour vous endormir.';
  }

  @override
  String get sleepAndCrises => 'Sommeil et crises';

  @override
  String sleepBeforeCrisis(
    String before,
    int beforeCount,
    String other,
    int otherCount,
  ) {
    return 'Qualité moyenne des nuits avant un jour de crise $before/10 ($beforeCount nuits). Les autres nuits $other/10 ($otherCount nuits).';
  }

  @override
  String get sleepTips => 'Ce que conseille la TCC de l\'insomnie';

  @override
  String get sleepTipGetUp =>
      'Si vous ne dormez pas au bout d\'environ 20 minutes, levez-vous, faites quelque chose de calme dans la pénombre, et revenez au lit quand le sommeil arrive.';

  @override
  String get sleepTipBedForSleep =>
      'Gardez le lit pour dormir. Pas d\'écran, de travail ni de ruminations au lit.';

  @override
  String get sleepTipSameTime =>
      'Levez-vous à la même heure tous les jours, week-end compris, même après une mauvaise nuit.';

  @override
  String get sleepTipNaps =>
      'Si vous faites une sieste, gardez-la courte et en début d\'après-midi.';

  @override
  String get sleepTipRestriction =>
      'La restriction du temps passé au lit est très efficace, mais elle se fait avec un professionnel, car elle fatigue beaucoup au début et ne convient pas à tout le monde.';

  @override
  String get noNightYet => 'Aucune nuit notée.';

  @override
  String get problemSolving => 'Résoudre un problème';

  @override
  String get solveProblem => 'Commencer';

  @override
  String get problems => 'Problèmes';

  @override
  String get thoughtRecords => 'Fiches de pensées';

  @override
  String get problemCardHint =>
      'Quand le problème est réel (une démarche, un conflit, une décision) et pas une pensée à examiner.';

  @override
  String get problemIntro =>
      'Cinq étapes, à faire à votre rythme. Vous pouvez enregistrer à tout moment et revenir plus tard.';

  @override
  String get problemStepDefine => 'Définir le problème';

  @override
  String get problemField => 'Le problème';

  @override
  String get problemFieldHint => 'Le plus concret possible. Qui, quoi, quand.';

  @override
  String get goalField => 'Ce que vous voulez obtenir';

  @override
  String get goalFieldHint =>
      'Un résultat que vous pourrez constater, par exemple « avoir rappelé la CAF avant vendredi ».';

  @override
  String get problemStepOptions => 'Toutes les solutions';

  @override
  String get problemStepOptionsHint =>
      'Notez tout ce qui vient, même ce qui paraît impossible ou bizarre. On trie après.';

  @override
  String optionN(int n) {
    return 'Solution $n';
  }

  @override
  String get addOption => 'Ajouter une solution';

  @override
  String get problemStepWeigh => 'Peser et choisir';

  @override
  String get problemStepWeighHint =>
      'Pour chaque solution, le pour et le contre, puis choisissez celle qui vous paraît la plus faisable. Elle n\'a pas besoin d\'être parfaite.';

  @override
  String get pros => 'Pour';

  @override
  String get cons => 'Contre';

  @override
  String get chosenOption => 'Solution choisie';

  @override
  String get problemStepPlan => 'Le plan';

  @override
  String get planField => 'Ce que vous allez faire';

  @override
  String get planFieldHint =>
      'Le premier petit pas, et quand. Par exemple « mardi 10 h, écrire le mail ».';

  @override
  String get problemStepReview => 'Le bilan';

  @override
  String get problemStepReviewHint =>
      'Après avoir essayé. Si ça n\'a pas marché, revenez à l\'étape 3 et prenez une autre solution.';

  @override
  String get outcomeField => 'Comment ça s\'est passé';

  @override
  String get solvedField => 'Le problème est-il réglé ?';

  @override
  String get solvedLow => 'Pas du tout';

  @override
  String get solvedHigh => 'Complètement';

  @override
  String solvedScore(int score) {
    return 'réglé à $score/10';
  }

  @override
  String get deleteProblemQuestion => 'Supprimer ce problème ?';

  @override
  String get reportTitle => 'Résumé pour un professionnel';

  @override
  String get reportIntro =>
      'Un PDF à montrer ou à envoyer à votre médecin, psychologue ou psychiatre. Il reprend les questionnaires, les crises, le calendrier, le sommeil et les activités sur la période choisie. Les fiches de pensées, les problèmes et les notes d\'auto-compassion n\'y sont pas.';

  @override
  String get reportPeriodTitle => 'Période';

  @override
  String lastMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count derniers mois',
      one: 'Le dernier mois',
    );
    return '$_temp0';
  }

  @override
  String get reportIncludeNotes => 'Inclure les notes écrites des crises';

  @override
  String get reportIncludeNotesHint =>
      'La situation, les signes, ce qui a aidé et ce qui a aggravé. Sinon, seuls les choix cochés apparaissent.';

  @override
  String get reportPrivacy =>
      'Le PDF n\'est pas chiffré. Envoyez-le seulement à quelqu\'un en qui vous avez confiance.';

  @override
  String get reportShare => 'Partager le PDF';

  @override
  String get reportSave => 'Enregistrer le PDF';

  @override
  String reportPeriod(String from, String to) {
    return 'Du $from au $to';
  }

  @override
  String get reportDisclaimer =>
      'Notes personnelles tenues avec l\'application Refuge. Ce ne sont pas des données cliniques. Les questionnaires sont des outils de dépistage et ne posent pas de diagnostic.';

  @override
  String get reportQuestionnaires => 'Questionnaires';

  @override
  String get reportNothing => 'Rien de noté sur cette période.';

  @override
  String get reportDate => 'Date';

  @override
  String get reportQuestionnaire => 'Questionnaire';

  @override
  String get reportScore => 'Score';

  @override
  String get reportAboveThreshold => 'au-dessus du seuil';

  @override
  String get reportBelowThreshold => 'sous le seuil';

  @override
  String reportPhq9Item9(String dates) {
    return 'PHQ-9, question 9 (pensées de mort ou de se faire du mal) : réponse non nulle le $dates.';
  }

  @override
  String get reportCrisesAndDays => 'Crises et calendrier';

  @override
  String reportCrisisCounts(
    int total,
    int meltdowns,
    int shutdowns,
    int days,
    int good,
    int hard,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total crises',
      one: '1 crise',
      zero: 'Aucune crise',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
      zero: 'aucun jour',
    );
    return '$_temp0 (meltdown $meltdowns, shutdown $shutdowns) sur $_temp1. Jours notés sans crise : $good où ça allait, $hard difficiles.';
  }

  @override
  String get reportMonth => 'Mois';

  @override
  String get reportTopTriggers => 'Déclencheurs les plus fréquents';

  @override
  String get reportTopFeelings => 'Émotions et sensations les plus fréquentes';

  @override
  String get reportCrisisList => 'Liste des crises';

  @override
  String get reportKind => 'Type';

  @override
  String get reportLoadFatigue => 'Charge / fatigue (0-10)';

  @override
  String get reportCrisisNotes => 'Notes des crises';

  @override
  String reportSleepSummary(
    int nights,
    String bed,
    String wake,
    String inBed,
    String asleep,
    String quality,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights nuits notées',
      one: '1 nuit notée',
    );
    return '$_temp0. Coucher moyen $bed, lever moyen $wake, $inBed au lit, environ $asleep de sommeil, qualité moyenne $quality/10.';
  }

  @override
  String reportSleepDifficulties(int slow, int woken) {
    String _temp0 = intl.Intl.pluralLogic(
      slow,
      locale: localeName,
      other: '$slow nuits',
      one: '1 nuit',
      zero: 'aucune nuit',
    );
    String _temp1 = intl.Intl.pluralLogic(
      woken,
      locale: localeName,
      other: '$woken nuits',
      one: '1 nuit',
      zero: 'aucune nuit',
    );
    return 'Endormissement de plus de 20 minutes : $_temp0. Deux réveils ou plus : $_temp1.';
  }

  @override
  String reportActivities(int done, int planned) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done activités faites',
      one: '1 activité faite',
      zero: 'Aucune activité faite',
    );
    return '$_temp0 sur $planned prévues.';
  }

  @override
  String get reportFooter =>
      'Document créé par l\'utilisateur avec Refuge, une application d\'auto-assistance qui n\'est pas un dispositif médical.';

  @override
  String get reportLevel => 'Niveau';

  @override
  String get reportTriggers => 'Déclencheurs';

  @override
  String get reportFeelings => 'Émotions et sensations';

  @override
  String muscleGroupOf(int number, int count) {
    return 'Groupe $number sur $count';
  }

  @override
  String get tenseNow => 'Contractez';

  @override
  String get releaseNow => 'Relâchez';

  @override
  String get releaseHint =>
      'Laissez aller d\'un coup. Remarquez la différence entre la tension et la détente.';

  @override
  String get edit => 'Modifier';

  @override
  String get exposure => 'Exposition graduée';

  @override
  String get exposureCardHint =>
      'Quand une peur vous fait éviter des situations. On les affronte petit à petit, de la plus facile à la plus difficile.';

  @override
  String get newLadder => 'Nouvelle échelle';

  @override
  String get exposureLadders => 'Échelles d\'exposition';

  @override
  String get exposureLadder => 'Échelle d\'exposition';

  @override
  String stepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '1 étape',
      zero: 'aucune étape',
    );
    return '$_temp0';
  }

  @override
  String get exposureIntro =>
      'Listez des situations que vous évitez à cause de cette peur, des plus faciles aux plus difficiles. Pour chacune, notez la peur que vous pensez ressentir, de 0 à 10. Prévoyez au moins une étape facile, autour de 3 sur 10, pour commencer.';

  @override
  String get exposureWarning =>
      'L\'exposition sert pour une peur trop forte par rapport au danger réel. Elle ne sert pas à vous habituer à une surcharge sensorielle ni à cacher votre autisme. Si une étape vous rapproche d\'un meltdown ou d\'un shutdown, arrêtez et choisissez une étape plus facile. Pour une peur très intense ou liée à un traumatisme, faites-vous accompagner par un professionnel.';

  @override
  String get ladderFear => 'Ce que je crains ou évite';

  @override
  String get ladderFearHint => 'Par exemple : téléphoner à des inconnus.';

  @override
  String get ladderGoal => 'Ce que je voudrais pouvoir faire';

  @override
  String get ladderGoalHint =>
      'Par exemple : appeler moi-même le cabinet médical.';

  @override
  String ladderGoalShown(String goal) {
    return 'Objectif : $goal';
  }

  @override
  String get ladderSteps => 'Étapes';

  @override
  String get ladderStepsHint =>
      'Elles seront rangées de la plus facile à la plus difficile.';

  @override
  String stepN(int number) {
    return 'Étape $number';
  }

  @override
  String get expectedFear => 'Peur prévue';

  @override
  String expectedFearShown(int fear) {
    return 'Peur prévue : $fear/10';
  }

  @override
  String get fearNone => 'Aucune peur';

  @override
  String get fearWorst => 'La pire possible';

  @override
  String get addStep => 'Ajouter une étape';

  @override
  String get removeStep => 'Retirer l\'étape';

  @override
  String get deleteLadderQuestion =>
      'Supprimer cette échelle et tous ses essais ?';

  @override
  String get exposureHowTo =>
      'Commencez par l\'étape la plus facile. Avant, notez ce que vous craignez qu\'il arrive. Restez dans la situation sans fuir et sans vos protections (garder le téléphone en main, partir avant la fin, vous faire accompagner...), assez longtemps pour vérifier si votre crainte se réalise. Après, notez ce qui s\'est vraiment passé. Refaites la même étape plusieurs fois, et passez à la suivante quand elle vous paraît faisable.';

  @override
  String get noStepYet => 'Aucune étape. Modifiez l\'échelle pour en ajouter.';

  @override
  String attemptCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count essais',
      one: '1 essai',
      zero: 'pas encore essayée',
    );
    return '$_temp0';
  }

  @override
  String lastPeakFear(int fear) {
    return 'peur max la dernière fois : $fear/10';
  }

  @override
  String get exposureStep => 'Étape';

  @override
  String get newAttempt => 'Noter un essai';

  @override
  String get attempts => 'Essais';

  @override
  String get noAttemptYet => 'Aucun essai pour l\'instant.';

  @override
  String fearBeforeShort(int fear) {
    return 'avant : $fear/10';
  }

  @override
  String fearPeakShort(int fear) {
    return 'max : $fear/10';
  }

  @override
  String fearAfterShort(int fear) {
    return 'fin : $fear/10';
  }

  @override
  String get attempt => 'Essai';

  @override
  String get attemptBefore => 'Avant';

  @override
  String get attemptExpectation => 'Ce que je crains qu\'il arrive';

  @override
  String get attemptExpectationHint =>
      'Soyez précis : qu\'est-ce qui se passerait, et à quel point en êtes-vous sûr(e) ?';

  @override
  String get fearBefore => 'Peur avant de commencer';

  @override
  String get attemptAfter => 'Après';

  @override
  String get fearPeak => 'Peur la plus forte pendant l\'essai';

  @override
  String get fearAfter => 'Peur à la fin';

  @override
  String get attemptOutcome => 'Ce qui s\'est passé';

  @override
  String get attemptOutcomeHint =>
      'Ce que vous craigniez est-il arrivé ? Qu\'en retenez-vous ?';

  @override
  String get deleteAttemptQuestion => 'Supprimer cet essai ?';

  @override
  String get selfCompassion => 'Auto-compassion';

  @override
  String get compassionCardHint =>
      'Après une crise ou un moment où vous vous en voulez. Vous vous écrivez comme vous écririez à un ami.';

  @override
  String get compassionWrite => 'Écrire';

  @override
  String get compassionNotes => 'Notes d\'auto-compassion';

  @override
  String get compassionIntro =>
      'Il arrive qu\'on se parle plus durement qu\'on ne parlerait à un ami. Cet exercice propose de vous écrire comme vous lui écririez. Rien n\'est obligatoire, et vous pouvez enregistrer à tout moment pour revenir plus tard.';

  @override
  String get compassionWarningTitle => 'Avant de commencer';

  @override
  String get compassionWarning =>
      'Cet exercice peut faire remonter des émotions pénibles ou des souvenirs douloureux. C\'est arrivé à plus de la moitié des adultes autistes qui ont suivi un programme d\'auto-compassion, et pour beaucoup la gêne a diminué avec la pratique. Si c\'est trop, arrêtez. Vous pourrez y revenir un autre jour, ou pas du tout. Si vous allez très mal en ce moment ou si vous pensez au suicide, ne le faites pas seul(e). Faites-le avec un professionnel ou une personne de confiance.';

  @override
  String get compassionStepEvent => 'Ce qui s\'est passé';

  @override
  String compassionAfterCrisis(String date) {
    return 'Après la crise du $date';
  }

  @override
  String get compassionEvent => 'Les faits';

  @override
  String get compassionEventHint =>
      'Sans vous juger, comme une caméra les aurait filmés.';

  @override
  String get blameNow => 'À quel point vous vous en voulez';

  @override
  String get blameLow => 'Pas du tout';

  @override
  String get blameHigh => 'Énormément';

  @override
  String get compassionStepSelfTalk => 'Ce que vous vous dites';

  @override
  String get compassionSelfTalk => 'Ce que je me dis depuis';

  @override
  String get compassionSelfTalkHint =>
      'Mot pour mot si possible, par exemple « J\'ai tout gâché » ou « Je suis nul(le) ».';

  @override
  String get compassionStepFriend => 'Si c\'était arrivé à un ami';

  @override
  String get compassionStepFriendHint =>
      'Imaginez qu\'une personne que vous aimez bien ait vécu exactement la même chose. Si c\'est difficile à imaginer, pensez à ce que vous dirait quelqu\'un qui tient à vous.';

  @override
  String get compassionToFriend => 'Ce que je lui dirais';

  @override
  String get compassionToFriendHint =>
      'Par exemple « Tu étais épuisé(e) et il y avait trop de bruit. Tu as tenu aussi longtemps que tu as pu. »';

  @override
  String get compassionNotAlone =>
      'Dans les études, d\'autres adultes autistes décrivent eux aussi une surcharge, puis une perte de contrôle ou un arrêt complet. Vous n\'êtes pas seul(e) à vivre ça.';

  @override
  String get compassionStepSelf => 'Ce que vous pouvez vous dire';

  @override
  String get compassionStepSelfHint =>
      'Reprenez ce que vous diriez à cet ami et écrivez-le pour vous. Des mots justes suffisent, pas besoin de compliments.';

  @override
  String get compassionToSelf => 'Ce que je me dis maintenant';

  @override
  String get compassionToSelfHint =>
      'Par exemple « J\'étais épuisé(e) et il y avait trop de bruit. J\'ai tenu aussi longtemps que j\'ai pu. »';

  @override
  String get blameAfter => 'À quel point vous vous en voulez maintenant';

  @override
  String get compassionBackdraft =>
      'C\'est plus fort qu\'au début. Cela arrive avec cet exercice, et ce n\'est pas un échec. Laissez-le pour aujourd\'hui. Il y a de quoi redescendre dans l\'onglet Apaiser.';

  @override
  String get deleteCompassionQuestion => 'Supprimer cette note ?';

  @override
  String get afterCrisisTitle => 'Après la crise';

  @override
  String get afterCrisisBody =>
      'Si vous vous en voulez depuis votre dernière crise, un exercice court propose de vous écrire comme vous écririez à un ami. Il peut remuer. À faire quand vous êtes reposé(e), ou pas du tout. La note sera rangée dans l\'onglet Pensées.';

  @override
  String get afterCrisisTry => 'Essayer';

  @override
  String get notThisTime => 'Pas cette fois';

  @override
  String get imaginedPlace => 'Lieu sûr imaginé';

  @override
  String get imaginedPlaceEmpty =>
      'Un endroit, réel ou inventé, où vous vous sentez en sécurité, décrit avec vos sens. Préparez-le au calme et allez-y quelques fois avant d\'en avoir besoin, pour qu\'il revienne plus facilement pendant une crise.';

  @override
  String get imaginedPlaceReady =>
      'Allez-y de temps en temps quand vous allez bien. Il s\'ouvre aussi depuis votre plan de crise.';

  @override
  String get goThere => 'Y aller';

  @override
  String get describePlace => 'Le décrire';

  @override
  String get editPlace => 'Modifier';

  @override
  String get goToImaginedPlace => 'Aller dans mon lieu sûr';

  @override
  String get placeEditIntro =>
      'Choisissez un endroit calme, réel ou inventé : une pièce, une plage, une forêt, un lieu qui n\'existe pas. Décrivez ce que vous y percevez avec chaque sens, en phrases courtes. Environ 4 % des gens ne voient pas d\'images dans leur tête. Si c\'est votre cas, passez par les sons, le toucher ou ce que vous savez de l\'endroit. Chaque champ peut rester vide.';

  @override
  String get placeWarningTitle => 'Avant de commencer';

  @override
  String get placeWarning =>
      'Choisissez un lieu qui n\'est lié à aucun souvenir pénible, de préférence sans personne d\'autre. Chez des personnes qui ont vécu un traumatisme, le lieu peut se troubler et faire remonter des souvenirs. Si cela arrive, ouvrez les yeux et arrêtez. Il y a de quoi redescendre dans l\'onglet Apaiser. Pour un trauma, voyez un professionnel formé.';

  @override
  String get placeName => 'Son nom';

  @override
  String get placeNameHint =>
      'Un mot pour le retrouver, par exemple « la cabane ».';

  @override
  String get placeSight => 'Ce que je vois';

  @override
  String get placeSightHint =>
      'Les couleurs, la lumière, les formes autour de moi.';

  @override
  String get placeSound => 'Ce que j\'entends';

  @override
  String get placeSoundHint =>
      'Par exemple la pluie sur le toit, le vent, ou le silence.';

  @override
  String get placeTouch => 'Ce que je sens sur ma peau';

  @override
  String get placeTouchHint =>
      'La température, le sol sous mes pieds, un plaid, l\'air.';

  @override
  String get placeSmell => 'Les odeurs';

  @override
  String get placeSmellHint => 'Par exemple le bois, l\'herbe, le pain.';

  @override
  String get placeGoThere =>
      'Vous allez dans votre lieu sûr. Lisez chaque étape, puis fermez les yeux si vous voulez et restez-y un moment avant de passer à la suite.';

  @override
  String placeGoTo(String name) {
    return 'Vous allez dans votre lieu : $name. Lisez chaque étape, puis fermez les yeux si vous voulez et restez-y un moment avant de passer à la suite.';
  }

  @override
  String get placeYouSee => 'Ce que vous voyez';

  @override
  String get placeYouHear => 'Ce que vous entendez';

  @override
  String get placeYouFeel => 'Sur votre peau';

  @override
  String get placeYouSmell => 'Les odeurs';

  @override
  String get placeStay =>
      'Restez-y aussi longtemps que vous voulez. Si le lieu devient désagréable, ouvrez les yeux et revenez ici.';

  @override
  String get placeNext => 'Suivant';

  @override
  String get placeDone => 'Terminer';

  @override
  String get selfMessages => 'Messages pour moi';

  @override
  String get mySelfMessages => 'Mes messages';

  @override
  String get selfMessagesIntro =>
      'Pendant une crise, les mêmes pensées tournent en boucle et le recul disparaît. Un jour calme, écrivez, enregistrez ou filmez ce que vous aurez besoin d\'entendre à ce moment-là. Pendant la crise, ils s\'ouvrent depuis le plan, un par un, dans l\'ordre de cette liste.';

  @override
  String get selfMessagesIdeas =>
      'Quelques idées : « Ce que j\'ai perçu n\'est pas forcément la réalité. » « Je n\'ai rien à régler maintenant. » « Ça passe toujours, même si je n\'y crois pas sur le moment. » « Je relirai la situation demain, reposé(e). »';

  @override
  String get selfMessagesLoopTitle => 'Une fois, pas en boucle';

  @override
  String get selfMessagesLoop =>
      'Lisez ou écoutez vos messages une fois, puis passez à ce que dit votre plan. Les rejouer sans arrêt pour se rassurer entretient l\'anxiété au lieu de la calmer. Si vous vous surprenez à le faire, fermez l\'écran et changez d\'activité.';

  @override
  String get noSelfMessage => 'Aucun message pour l\'instant.';

  @override
  String get reorderHint => 'Faites glisser un message pour changer l\'ordre.';

  @override
  String get addTextMessage => 'Écrire';

  @override
  String get addAudioMessage => 'Enregistrer ma voix';

  @override
  String get addVideoMessage => 'Me filmer';

  @override
  String get textMessage => 'Message écrit';

  @override
  String get audioMessage => 'Message audio';

  @override
  String get videoMessage => 'Message vidéo';

  @override
  String get selfMessageBody => 'Message';

  @override
  String get selfMessageBodyHint =>
      'Court, avec des mots simples, comme si vous parliez à vous-même au pire moment.';

  @override
  String get selfMessageTitle => 'Titre';

  @override
  String get selfMessageTitleHint =>
      'Facultatif. S\'affiche sous l\'enregistrement pendant la crise.';

  @override
  String get deleteSelfMessageQuestion => 'Supprimer ce message ?';

  @override
  String get stopRecording => 'Arrêter';

  @override
  String get recordAgain => 'Recommencer';

  @override
  String get filmAgain => 'Refilmer';

  @override
  String get switchCamera => 'Changer de caméra';

  @override
  String recordLimit(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes au plus.',
      one: '1 minute au plus.',
    );
    return '$_temp0';
  }

  @override
  String get microphoneDenied =>
      'Refuge n\'a pas accès au micro. Autorisez-le dans les réglages.';

  @override
  String get cameraDenied =>
      'Refuge n\'a pas accès à la caméra ou au micro. Autorisez-les dans les réglages.';

  @override
  String get noCamera => 'Aucune caméra trouvée.';

  @override
  String recordingFailed(String error) {
    return 'L\'enregistrement n\'a pas marché : $error';
  }

  @override
  String get videoUnavailable =>
      'Les vidéos se lisent sur le téléphone ou dans la version web, pas sur cet ordinateur.';

  @override
  String get play => 'Lire';

  @override
  String get pause => 'Pause';

  @override
  String get nextMessage => 'Message suivant';

  @override
  String get previousMessage => 'Précédent';

  @override
  String messagePosition(int index, int count) {
    return '$index sur $count';
  }

  @override
  String get film => 'Filmer';

  @override
  String get howItWorks => 'Comment ça marche';

  @override
  String get moreInfo => 'En savoir plus';

  @override
  String seeAll(int count) {
    return 'Tout voir ($count)';
  }

  @override
  String get seeLess => 'Voir moins';
}
