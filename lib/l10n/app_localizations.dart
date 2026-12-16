import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refuge'**
  String get appTitle;

  /// No description provided for @navBreathe.
  ///
  /// In fr, this message translates to:
  /// **'Apaiser'**
  String get navBreathe;

  /// No description provided for @navMeasure.
  ///
  /// In fr, this message translates to:
  /// **'Mesurer'**
  String get navMeasure;

  /// No description provided for @navActivities.
  ///
  /// In fr, this message translates to:
  /// **'Activités'**
  String get navActivities;

  /// No description provided for @navThoughts.
  ///
  /// In fr, this message translates to:
  /// **'Pensées'**
  String get navThoughts;

  /// No description provided for @getHelp.
  ///
  /// In fr, this message translates to:
  /// **'Aide'**
  String get getHelp;

  /// No description provided for @start.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get start;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// No description provided for @unsavedQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Quitter sans enregistrer ? Ce que vous venez de saisir sera perdu.'**
  String get unsavedQuestion;

  /// No description provided for @stay.
  ///
  /// In fr, this message translates to:
  /// **'Rester'**
  String get stay;

  /// No description provided for @leave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter'**
  String get leave;

  /// No description provided for @done.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get done;

  /// No description provided for @history.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get history;

  /// No description provided for @none.
  ///
  /// In fr, this message translates to:
  /// **'Aucun'**
  String get none;

  /// No description provided for @storageError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de lire les données enregistrées : {error}'**
  String storageError(String error);

  /// No description provided for @evidenceStrong.
  ///
  /// In fr, this message translates to:
  /// **'Preuves solides'**
  String get evidenceStrong;

  /// No description provided for @evidenceModerate.
  ///
  /// In fr, this message translates to:
  /// **'Preuves modérées'**
  String get evidenceModerate;

  /// No description provided for @evidenceLimited.
  ///
  /// In fr, this message translates to:
  /// **'Preuves limitées'**
  String get evidenceLimited;

  /// No description provided for @evidenceMeasure.
  ///
  /// In fr, this message translates to:
  /// **'Questionnaire validé'**
  String get evidenceMeasure;

  /// No description provided for @breatheIntro.
  ///
  /// In fr, this message translates to:
  /// **'Trois exercices pour faire baisser le stress sur le moment. Notez votre stress avant et après. Au fil des séances, vous verrez ce que l\'exercice change pour vous.'**
  String get breatheIntro;

  /// No description provided for @noBreathingYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune séance pour l\'instant.'**
  String get noBreathingYet;

  /// No description provided for @breathingAverage.
  ///
  /// In fr, this message translates to:
  /// **'Votre stress change en moyenne de {change} points sur {count} séances.'**
  String breathingAverage(String change, int count);

  /// No description provided for @breathingAverageNote.
  ///
  /// In fr, this message translates to:
  /// **'C\'est votre ressenti juste après l\'exercice. Ça ne dit rien d\'un effet durable.'**
  String get breathingAverageNote;

  /// No description provided for @stressChange.
  ///
  /// In fr, this message translates to:
  /// **'{before} → {after}'**
  String stressChange(int before, int after);

  /// No description provided for @stressNow.
  ///
  /// In fr, this message translates to:
  /// **'Votre niveau de stress maintenant'**
  String get stressNow;

  /// No description provided for @stressLow.
  ///
  /// In fr, this message translates to:
  /// **'Aucun stress'**
  String get stressLow;

  /// No description provided for @stressHigh.
  ///
  /// In fr, this message translates to:
  /// **'Le pire possible'**
  String get stressHigh;

  /// No description provided for @sessionDone.
  ///
  /// In fr, this message translates to:
  /// **'Séance terminée : {minutes} min {seconds} s.'**
  String sessionDone(int minutes, int seconds);

  /// No description provided for @breatheIn.
  ///
  /// In fr, this message translates to:
  /// **'Inspirez'**
  String get breatheIn;

  /// No description provided for @breatheInAgain.
  ///
  /// In fr, this message translates to:
  /// **'Encore un peu'**
  String get breatheInAgain;

  /// No description provided for @breatheOut.
  ///
  /// In fr, this message translates to:
  /// **'Expirez lentement'**
  String get breatheOut;

  /// No description provided for @breathingViewCircle.
  ///
  /// In fr, this message translates to:
  /// **'Cercle'**
  String get breathingViewCircle;

  /// No description provided for @breathingViewWave.
  ///
  /// In fr, this message translates to:
  /// **'Courbe'**
  String get breathingViewWave;

  /// No description provided for @voiceCues.
  ///
  /// In fr, this message translates to:
  /// **'Guidage vocal'**
  String get voiceCues;

  /// No description provided for @voiceCuesHint.
  ///
  /// In fr, this message translates to:
  /// **'Une voix explique l\'exercice puis dit quoi faire à chaque étape, pour le faire les yeux fermés. Pensez au volume, ou à des écouteurs.'**
  String get voiceCuesHint;

  /// No description provided for @listenToInstructions.
  ///
  /// In fr, this message translates to:
  /// **'Écoutez la consigne'**
  String get listenToInstructions;

  /// No description provided for @skipInstructions.
  ///
  /// In fr, this message translates to:
  /// **'Passer la consigne'**
  String get skipInstructions;

  /// No description provided for @vibrateCues.
  ///
  /// In fr, this message translates to:
  /// **'Vibrer à chaque changement'**
  String get vibrateCues;

  /// No description provided for @vibrateCuesBreathing.
  ///
  /// In fr, this message translates to:
  /// **'Une vibration pour inspirer, deux pour expirer, pour suivre sans regarder l\'écran. Dépend du réglage de retour tactile du téléphone.'**
  String get vibrateCuesBreathing;

  /// No description provided for @vibrateCuesRelaxation.
  ///
  /// In fr, this message translates to:
  /// **'Une vibration pour contracter, deux pour relâcher, pour suivre sans regarder l\'écran. Dépend du réglage de retour tactile du téléphone.'**
  String get vibrateCuesRelaxation;

  /// No description provided for @stillGuideNote.
  ///
  /// In fr, this message translates to:
  /// **'Les animations sont désactivées sur cet appareil. L\'écran affiche la consigne et un décompte, sans cercle ni courbe en mouvement.'**
  String get stillGuideNote;

  /// No description provided for @timeLeft.
  ///
  /// In fr, this message translates to:
  /// **'Reste {time}'**
  String timeLeft(String time);

  /// No description provided for @finishNow.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter'**
  String get finishNow;

  /// No description provided for @measureIntro.
  ///
  /// In fr, this message translates to:
  /// **'Des questionnaires validés, utilisés par les médecins. Le PHQ-9 et le GAD-7 suivent l\'humeur et l\'anxiété sur les deux dernières semaines, donc inutile de les remplir plus souvent. L\'AQ-10 aide à savoir s\'il faut demander un bilan pour l\'autisme. Il se passe une seule fois.'**
  String get measureIntro;

  /// No description provided for @lastScore.
  ///
  /// In fr, this message translates to:
  /// **'Dernier score : {score} ({date})'**
  String lastScore(String score, String date);

  /// No description provided for @latestScores.
  ///
  /// In fr, this message translates to:
  /// **'Derniers scores, du plus ancien au plus récent : {scores}'**
  String latestScores(String scores);

  /// No description provided for @retakeFrom.
  ///
  /// In fr, this message translates to:
  /// **'Vous pourrez le refaire à partir du {date}.'**
  String retakeFrom(String date);

  /// No description provided for @fillIn.
  ///
  /// In fr, this message translates to:
  /// **'Remplir'**
  String get fillIn;

  /// No description provided for @historyCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 résultat} other{{count} résultats}}'**
  String historyCount(int count);

  /// No description provided for @deleteResultQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce résultat ?'**
  String get deleteResultQuestion;

  /// No description provided for @seeResult.
  ///
  /// In fr, this message translates to:
  /// **'Voir le résultat'**
  String get seeResult;

  /// No description provided for @severity.
  ///
  /// In fr, this message translates to:
  /// **'Niveau {band}'**
  String severity(String band);

  /// No description provided for @aboveThreshold.
  ///
  /// In fr, this message translates to:
  /// **'Votre score est de {threshold} ou plus. C\'est le seuil à partir duquel on conseille d\'en parler à un médecin ou à un psychologue.'**
  String aboveThreshold(int threshold);

  /// No description provided for @belowThreshold.
  ///
  /// In fr, this message translates to:
  /// **'Votre score est sous {threshold}, le seuil habituel pour consulter. Si vous allez mal malgré tout, votre ressenti compte plus que ce chiffre. Parlez-en.'**
  String belowThreshold(int threshold);

  /// No description provided for @screeningNotDiagnosis.
  ///
  /// In fr, this message translates to:
  /// **'Ce questionnaire sert au dépistage et au suivi. Il ne pose pas de diagnostic, seul un professionnel peut le faire.'**
  String get screeningNotDiagnosis;

  /// No description provided for @safetyMessage.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez indiqué avoir pensé à la mort ou à vous faire du mal. Vous n\'êtes pas seul(e). Le 3114 répond 24 h/24, gratuitement, et vous pouvez aussi l\'appeler juste pour en parler.'**
  String get safetyMessage;

  /// No description provided for @planActivity.
  ///
  /// In fr, this message translates to:
  /// **'Planifier'**
  String get planActivity;

  /// No description provided for @activitiesIntro.
  ///
  /// In fr, this message translates to:
  /// **'Quand le moral baisse, on fait moins de choses, et faire moins de choses fait baisser le moral. Pour casser ce cercle, planifiez de petites activités qui font plaisir ou qui donnent un sentiment d\'avoir accompli quelque chose. Faites-les même sans envie, puis notez ce qu\'elles vous ont apporté.'**
  String get activitiesIntro;

  /// No description provided for @whatHelped.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui vous fait du bien'**
  String get whatHelped;

  /// No description provided for @whatHelpedHint.
  ///
  /// In fr, this message translates to:
  /// **'Les activités les mieux notées, à replanifier.'**
  String get whatHelpedHint;

  /// No description provided for @pleasureMastery.
  ///
  /// In fr, this message translates to:
  /// **'plaisir {pleasure}, accomplissement {mastery}'**
  String pleasureMastery(int pleasure, int mastery);

  /// No description provided for @planned.
  ///
  /// In fr, this message translates to:
  /// **'À faire'**
  String get planned;

  /// No description provided for @nothingPlanned.
  ///
  /// In fr, this message translates to:
  /// **'Rien de prévu. Commencez petit, par exemple une marche de 10 minutes, un appel à quelqu\'un ou un tiroir à ranger.'**
  String get nothingPlanned;

  /// No description provided for @plannedLate.
  ///
  /// In fr, this message translates to:
  /// **'Prévu le {date}'**
  String plannedLate(String date);

  /// No description provided for @markDone.
  ///
  /// In fr, this message translates to:
  /// **'C\'est fait'**
  String get markDone;

  /// No description provided for @doneActivities.
  ///
  /// In fr, this message translates to:
  /// **'Faites'**
  String get doneActivities;

  /// No description provided for @activityTitle.
  ///
  /// In fr, this message translates to:
  /// **'Activité'**
  String get activityTitle;

  /// No description provided for @activityTitleHint.
  ///
  /// In fr, this message translates to:
  /// **'Quelque chose de précis et faisable, par exemple « marcher 10 minutes après le déjeuner ».'**
  String get activityTitleHint;

  /// No description provided for @pleasure.
  ///
  /// In fr, this message translates to:
  /// **'Plaisir'**
  String get pleasure;

  /// No description provided for @pleasureHigh.
  ///
  /// In fr, this message translates to:
  /// **'Très agréable'**
  String get pleasureHigh;

  /// No description provided for @mastery.
  ///
  /// In fr, this message translates to:
  /// **'Accomplissement'**
  String get mastery;

  /// No description provided for @masteryHigh.
  ///
  /// In fr, this message translates to:
  /// **'Très fier(e) de l\'avoir fait'**
  String get masteryHigh;

  /// No description provided for @newThoughtRecord.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle fiche'**
  String get newThoughtRecord;

  /// No description provided for @thoughtsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Une émotion forte vient souvent avec une pensée automatique, qu\'on prend pour un fait sans la vérifier. La fiche aide à la repérer, à la confronter aux faits et à trouver une pensée plus juste. Le but est d\'arriver à une pensée exacte, même si elle n\'est pas positive.'**
  String get thoughtsIntro;

  /// No description provided for @noThoughtRecordYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune fiche pour l\'instant.'**
  String get noThoughtRecordYet;

  /// No description provided for @thoughtRecord.
  ///
  /// In fr, this message translates to:
  /// **'Fiche de pensées'**
  String get thoughtRecord;

  /// No description provided for @deleteThoughtRecordQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette fiche ?'**
  String get deleteThoughtRecordQuestion;

  /// No description provided for @stepWhatHappened.
  ///
  /// In fr, this message translates to:
  /// **'1. Ce qui s\'est passé'**
  String get stepWhatHappened;

  /// No description provided for @stepExamine.
  ///
  /// In fr, this message translates to:
  /// **'2. Examiner la pensée'**
  String get stepExamine;

  /// No description provided for @situation.
  ///
  /// In fr, this message translates to:
  /// **'Situation'**
  String get situation;

  /// No description provided for @situationHint.
  ///
  /// In fr, this message translates to:
  /// **'Où, quand, avec qui. Les faits, comme une caméra les aurait filmés.'**
  String get situationHint;

  /// No description provided for @emotion.
  ///
  /// In fr, this message translates to:
  /// **'Émotion'**
  String get emotion;

  /// No description provided for @emotionHint.
  ///
  /// In fr, this message translates to:
  /// **'Un mot, par exemple tristesse, colère, peur, honte, culpabilité…'**
  String get emotionHint;

  /// No description provided for @intensity.
  ///
  /// In fr, this message translates to:
  /// **'Intensité de l\'émotion'**
  String get intensity;

  /// No description provided for @intensityHigh.
  ///
  /// In fr, this message translates to:
  /// **'La plus forte possible'**
  String get intensityHigh;

  /// No description provided for @automaticThought.
  ///
  /// In fr, this message translates to:
  /// **'Pensée automatique'**
  String get automaticThought;

  /// No description provided for @automaticThoughtHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui vous est passé par la tête à ce moment-là, mot pour mot si possible.'**
  String get automaticThoughtHint;

  /// No description provided for @evidenceFor.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui va dans le sens de cette pensée'**
  String get evidenceFor;

  /// No description provided for @evidenceForHint.
  ///
  /// In fr, this message translates to:
  /// **'Des faits, pas des impressions.'**
  String get evidenceForHint;

  /// No description provided for @evidenceAgainst.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui ne colle pas avec cette pensée'**
  String get evidenceAgainst;

  /// No description provided for @evidenceAgainstHint.
  ///
  /// In fr, this message translates to:
  /// **'Y a-t-il d\'autres explications ? Que diriez-vous à un ami qui penserait ça ?'**
  String get evidenceAgainstHint;

  /// No description provided for @balancedThought.
  ///
  /// In fr, this message translates to:
  /// **'Pensée plus juste'**
  String get balancedThought;

  /// No description provided for @balancedThoughtHint.
  ///
  /// In fr, this message translates to:
  /// **'Une pensée qui tient compte de tous les faits. Elle n\'a pas besoin d\'être positive.'**
  String get balancedThoughtHint;

  /// No description provided for @intensityNow.
  ///
  /// In fr, this message translates to:
  /// **'Intensité de l\'émotion maintenant'**
  String get intensityNow;

  /// No description provided for @sourcesIntro.
  ///
  /// In fr, this message translates to:
  /// **'Refuge ne propose que des outils étudiés dans des travaux publiés dans des revues à comité de lecture. Pour chacun, cette page dit ce que montrent les études et quelles sont leurs limites. Quand un outil repose sur une recommandation clinique sans essai, c\'est indiqué.'**
  String get sourcesIntro;

  /// No description provided for @notMedicalDevice.
  ///
  /// In fr, this message translates to:
  /// **'Refuge n\'est pas un dispositif médical et ne remplace pas un suivi. Vos données restent sur cet appareil, dans une base chiffrée dont la clé est gardée par le trousseau du système.'**
  String get notMedicalDevice;

  /// No description provided for @notMedicalDeviceWeb.
  ///
  /// In fr, this message translates to:
  /// **'Refuge n\'est pas un dispositif médical et ne remplace pas un suivi. Dans la version web, vos données restent dans ce navigateur, sans chiffrement : utilisez-la pour essayer, pas pour vos vraies données.'**
  String get notMedicalDeviceWeb;

  /// No description provided for @trialNotice.
  ///
  /// In fr, this message translates to:
  /// **'Version d\'essai. Vos données restent dans ce navigateur, sans chiffrement. Ne l\'utilisez pas pour vos vraies données.'**
  String get trialNotice;

  /// No description provided for @trialGetApp.
  ///
  /// In fr, this message translates to:
  /// **'Installer l\'application'**
  String get trialGetApp;

  /// No description provided for @inTheApp.
  ///
  /// In fr, this message translates to:
  /// **'Dans l\'application'**
  String get inTheApp;

  /// No description provided for @leftOut.
  ///
  /// In fr, this message translates to:
  /// **'Laissé de côté'**
  String get leftOut;

  /// No description provided for @leftOutIntro.
  ///
  /// In fr, this message translates to:
  /// **'Ces approches sont courantes dans les applications de bien-être. Elles ne sont pas dans Refuge faute de preuves suffisantes.'**
  String get leftOutIntro;

  /// No description provided for @helpIntro.
  ///
  /// In fr, this message translates to:
  /// **'Si vous pensez au suicide, si vous êtes en danger ou si quelqu\'un l\'est, appelez maintenant.'**
  String get helpIntro;

  /// No description provided for @callNumber.
  ///
  /// In fr, this message translates to:
  /// **'Appeler le {number}'**
  String callNumber(String number);

  /// No description provided for @textNumber.
  ///
  /// In fr, this message translates to:
  /// **'Écrire au {number}'**
  String textNumber(String number);

  /// No description provided for @allHelpLines.
  ///
  /// In fr, this message translates to:
  /// **'Tous les numéros'**
  String get allHelpLines;

  /// No description provided for @helpAbroad.
  ///
  /// In fr, this message translates to:
  /// **'Numéros valables en France. Le 112 marche dans toute l\'Union européenne.'**
  String get helpAbroad;

  /// No description provided for @navCrisis.
  ///
  /// In fr, this message translates to:
  /// **'Journal'**
  String get navCrisis;

  /// No description provided for @evidenceConsensus.
  ///
  /// In fr, this message translates to:
  /// **'Recommandé, sans essai'**
  String get evidenceConsensus;

  /// No description provided for @logCrisis.
  ///
  /// In fr, this message translates to:
  /// **'Noter une crise'**
  String get logCrisis;

  /// No description provided for @crisisPlan.
  ///
  /// In fr, this message translates to:
  /// **'Plan de crise'**
  String get crisisPlan;

  /// No description provided for @crisisPlanEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Écrivez-le maintenant, à froid. Pendant un meltdown ou un shutdown, on ne peut plus réfléchir à ce qu\'il faut faire.'**
  String get crisisPlanEmpty;

  /// No description provided for @crisisPlanReady.
  ///
  /// In fr, this message translates to:
  /// **'Il s\'ouvre aussi en un geste avec le bouclier en haut de l\'écran.'**
  String get crisisPlanReady;

  /// No description provided for @openPlan.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir'**
  String get openPlan;

  /// No description provided for @writePlan.
  ///
  /// In fr, this message translates to:
  /// **'Écrire mon plan'**
  String get writePlan;

  /// No description provided for @editPlan.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get editPlan;

  /// No description provided for @crisisIntro.
  ///
  /// In fr, this message translates to:
  /// **'Après une crise, quand vous êtes reposé(e), notez ce qui l\'a précédée. Au fil des crises, les déclencheurs qui reviennent deviennent visibles, et vous pouvez agir avant que ça déborde, par exemple en prévoyant des pauses, en réduisant le bruit ou en refusant une sortie un jour de fatigue.'**
  String get crisisIntro;

  /// No description provided for @patterns.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui revient'**
  String get patterns;

  /// No description provided for @crisisCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 fois} other{{count} fois}}'**
  String crisisCount(int count);

  /// No description provided for @averageLoad.
  ///
  /// In fr, this message translates to:
  /// **'Avant une crise, charge sensorielle moyenne {load}/10, fatigue moyenne {fatigue}/10.'**
  String averageLoad(String load, String fatigue);

  /// No description provided for @patternsNote.
  ///
  /// In fr, this message translates to:
  /// **'Ces pistes ne prouvent aucune cause, mais elles sont utiles à montrer à un professionnel.'**
  String get patternsNote;

  /// No description provided for @noCrisisYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune crise notée.'**
  String get noCrisisYet;

  /// No description provided for @crisisEntry.
  ///
  /// In fr, this message translates to:
  /// **'Crise'**
  String get crisisEntry;

  /// No description provided for @deleteCrisisQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette crise ?'**
  String get deleteCrisisQuestion;

  /// No description provided for @deleteSleepQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette nuit ?'**
  String get deleteSleepQuestion;

  /// No description provided for @deleteActivityQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer « {title} » ?'**
  String deleteActivityQuestion(String title);

  /// No description provided for @crisisEntryHint.
  ///
  /// In fr, this message translates to:
  /// **'Remplissez quand vous êtes reposé(e), pas pendant la crise. Rien n\'est obligatoire : notez ce qui vous revient.'**
  String get crisisEntryHint;

  /// No description provided for @whatKind.
  ///
  /// In fr, this message translates to:
  /// **'Type de crise'**
  String get whatKind;

  /// No description provided for @whatCameBefore.
  ///
  /// In fr, this message translates to:
  /// **'Ce qu\'il y avait avant'**
  String get whatCameBefore;

  /// No description provided for @sensoryLoad.
  ///
  /// In fr, this message translates to:
  /// **'Charge sensorielle avant la crise'**
  String get sensoryLoad;

  /// No description provided for @sensoryLoadHigh.
  ///
  /// In fr, this message translates to:
  /// **'Saturation complète'**
  String get sensoryLoadHigh;

  /// No description provided for @fatigue.
  ///
  /// In fr, this message translates to:
  /// **'Fatigue avant la crise'**
  String get fatigue;

  /// No description provided for @fatigueHigh.
  ///
  /// In fr, this message translates to:
  /// **'Épuisement'**
  String get fatigueHigh;

  /// No description provided for @crisisSituationHint.
  ///
  /// In fr, this message translates to:
  /// **'Où, quand, ce que vous faisiez.'**
  String get crisisSituationHint;

  /// No description provided for @warningSigns.
  ///
  /// In fr, this message translates to:
  /// **'Signes avant-coureurs'**
  String get warningSigns;

  /// No description provided for @warningSignsHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous avez senti ou fait juste avant, par exemple irritabilité, besoin de fuir, sons trop forts, mots qui ne viennent plus...'**
  String get warningSignsHint;

  /// No description provided for @crisisHelped.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui a aidé'**
  String get crisisHelped;

  /// No description provided for @crisisHelpedHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui a raccourci ou adouci la crise.'**
  String get crisisHelpedHint;

  /// No description provided for @madeWorse.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui a empiré'**
  String get madeWorse;

  /// No description provided for @madeWorseHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qu\'on vous a dit ou fait, ce que vous avez essayé et qui n\'a pas marché.'**
  String get madeWorseHint;

  /// No description provided for @close.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get close;

  /// No description provided for @planDoNow.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je fais maintenant'**
  String get planDoNow;

  /// No description provided for @planGoTo.
  ///
  /// In fr, this message translates to:
  /// **'Où je vais'**
  String get planGoTo;

  /// No description provided for @showMessage.
  ///
  /// In fr, this message translates to:
  /// **'Montrer mon message'**
  String get showMessage;

  /// No description provided for @textContact.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à {name}'**
  String textContact(String name);

  /// No description provided for @planSigns.
  ///
  /// In fr, this message translates to:
  /// **'Mes signes que ça monte'**
  String get planSigns;

  /// No description provided for @planAskOthers.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je demande aux autres'**
  String get planAskOthers;

  /// No description provided for @planEditIntro.
  ///
  /// In fr, this message translates to:
  /// **'Écrivez court, avec des mots simples, car vous lirez ce plan à un moment où réfléchir est difficile. Une action par ligne. Pendant la crise, l\'écran s\'affiche en sombre, en gros caractères, sans animation.'**
  String get planEditIntro;

  /// No description provided for @planDoNowHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple, mettre le casque antibruit, m\'allonger dans le noir, me couvrir avec la couverture lestée, ne pas parler.'**
  String get planDoNowHint;

  /// No description provided for @planGoToHint.
  ///
  /// In fr, this message translates to:
  /// **'Un endroit calme et sombre où vous pouvez rester seul(e).'**
  String get planGoToHint;

  /// No description provided for @planSignsHint.
  ///
  /// In fr, this message translates to:
  /// **'Pour les repérer à temps et partir avant que ça déborde.'**
  String get planSignsHint;

  /// No description provided for @planAskOthersHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple, ne pas me toucher, ne pas me poser de questions, baisser la lumière, attendre que je revienne.'**
  String get planAskOthersHint;

  /// No description provided for @planMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message à montrer'**
  String get planMessage;

  /// No description provided for @planMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'S\'affiche en grand pour quelqu\'un qui est avec vous, par exemple : « Je suis autiste et en surcharge. Je ne peux pas parler. Laissez-moi 20 minutes au calme, je vais bien. »'**
  String get planMessageHint;

  /// No description provided for @planContactName.
  ///
  /// In fr, this message translates to:
  /// **'Personne à prévenir'**
  String get planContactName;

  /// No description provided for @planContactNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Quelqu\'un qui sait quoi faire.'**
  String get planContactNameHint;

  /// No description provided for @planContactPhone.
  ///
  /// In fr, this message translates to:
  /// **'Son numéro'**
  String get planContactPhone;

  /// No description provided for @planContactPhoneHint.
  ///
  /// In fr, this message translates to:
  /// **'Le plan propose de lui écrire par SMS, sans devoir parler.'**
  String get planContactPhoneHint;

  /// No description provided for @about.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// No description provided for @ambientSounds.
  ///
  /// In fr, this message translates to:
  /// **'Sons d\'ambiance'**
  String get ambientSounds;

  /// No description provided for @soundsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Des sons de nature pour se poser, ou pour couvrir les bruits autour de soi avec un casque.'**
  String get soundsIntro;

  /// No description provided for @soundTimer.
  ///
  /// In fr, this message translates to:
  /// **'Arrêt automatique'**
  String get soundTimer;

  /// No description provided for @noTimer.
  ///
  /// In fr, this message translates to:
  /// **'Jamais'**
  String get noTimer;

  /// No description provided for @minutes.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min'**
  String minutes(int minutes);

  /// No description provided for @stopsAt.
  ///
  /// In fr, this message translates to:
  /// **'S\'arrête à {time}, en baissant doucement.'**
  String stopsAt(String time);

  /// No description provided for @breathingHistory.
  ///
  /// In fr, this message translates to:
  /// **'Séances'**
  String get breathingHistory;

  /// No description provided for @reminders.
  ///
  /// In fr, this message translates to:
  /// **'Rappels'**
  String get reminders;

  /// No description provided for @backup.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde'**
  String get backup;

  /// No description provided for @remindersIntro.
  ///
  /// In fr, this message translates to:
  /// **'Les notifications affichent seulement un rappel neutre, sans rien de personnel.'**
  String get remindersIntro;

  /// No description provided for @activityReminder.
  ///
  /// In fr, this message translates to:
  /// **'Activité du jour'**
  String get activityReminder;

  /// No description provided for @activityReminderHint.
  ///
  /// In fr, this message translates to:
  /// **'Un rappel chaque jour pour prévoir ou noter une activité.'**
  String get activityReminderHint;

  /// No description provided for @checkInReminder.
  ///
  /// In fr, this message translates to:
  /// **'Refaire le point'**
  String get checkInReminder;

  /// No description provided for @checkInReminderHint.
  ///
  /// In fr, this message translates to:
  /// **'Un rappel deux semaines après votre dernier PHQ-9 ou GAD-7, puis une fois par semaine tant que vous ne l\'avez pas refait.'**
  String get checkInReminderHint;

  /// No description provided for @reminderTime.
  ///
  /// In fr, this message translates to:
  /// **'Heure : {time}'**
  String reminderTime(String time);

  /// No description provided for @nextReminder.
  ///
  /// In fr, this message translates to:
  /// **'Prochain rappel le {date}'**
  String nextReminder(String date);

  /// No description provided for @notificationsDenied.
  ///
  /// In fr, this message translates to:
  /// **'Les notifications sont bloquées. Autorisez-les pour Refuge dans les réglages du téléphone.'**
  String get notificationsDenied;

  /// No description provided for @reminderChannel.
  ///
  /// In fr, this message translates to:
  /// **'Rappels'**
  String get reminderChannel;

  /// No description provided for @activityNotification.
  ///
  /// In fr, this message translates to:
  /// **'Avez-vous prévu une activité aujourd\'hui ?'**
  String get activityNotification;

  /// No description provided for @checkInNotification.
  ///
  /// In fr, this message translates to:
  /// **'Cela fait deux semaines. Vous pouvez refaire le point.'**
  String get checkInNotification;

  /// No description provided for @backupIntro.
  ///
  /// In fr, this message translates to:
  /// **'Vos données restent sur ce téléphone. Si vous désinstallez Refuge ou si vous changez de téléphone, elles sont perdues. Une sauvegarde les copie dans un fichier protégé par un mot de passe, que vous rangez où vous voulez.'**
  String get backupIntro;

  /// No description provided for @createBackup.
  ///
  /// In fr, this message translates to:
  /// **'Créer une sauvegarde'**
  String get createBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer une sauvegarde'**
  String get restoreBackup;

  /// No description provided for @backupPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get backupPassword;

  /// No description provided for @backupPasswordConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Le même mot de passe'**
  String get backupPasswordConfirm;

  /// No description provided for @backupPasswordHint.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères minimum. Sans lui, personne ne peut lire le fichier, vous non plus.'**
  String get backupPasswordHint;

  /// No description provided for @passwordTooShort.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères minimum'**
  String get passwordTooShort;

  /// No description provided for @passwordMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les deux mots de passe ne sont pas les mêmes'**
  String get passwordMismatch;

  /// No description provided for @backupWorking.
  ///
  /// In fr, this message translates to:
  /// **'Chiffrement en cours, cela prend quelques secondes.'**
  String get backupWorking;

  /// No description provided for @backupSaved.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde enregistrée.'**
  String get backupSaved;

  /// No description provided for @restoreWarning.
  ///
  /// In fr, this message translates to:
  /// **'Les données du fichier vont remplacer toutes celles qui sont dans Refuge.'**
  String get restoreWarning;

  /// No description provided for @restore.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer'**
  String get restore;

  /// No description provided for @restoreDone.
  ///
  /// In fr, this message translates to:
  /// **'Données restaurées.'**
  String get restoreDone;

  /// No description provided for @wrongPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe incorrect.'**
  String get wrongPassword;

  /// No description provided for @invalidBackup.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier n\'est pas une sauvegarde Refuge.'**
  String get invalidBackup;

  /// No description provided for @recoveryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refuge n\'arrive pas à ouvrir vos données'**
  String get recoveryTitle;

  /// No description provided for @recoveryKeyUnreadable.
  ///
  /// In fr, this message translates to:
  /// **'Le trousseau du système, qui garde la clé de chiffrement, ne répond pas. Vos données n\'ont pas été modifiées. Réessayez, et redémarrez l\'appareil si cela continue.'**
  String get recoveryKeyUnreadable;

  /// No description provided for @recoveryKeyLost.
  ///
  /// In fr, this message translates to:
  /// **'La clé de chiffrement n\'est plus dans le trousseau du système. Sans elle, les données enregistrées ici ne peuvent plus être lues.'**
  String get recoveryKeyLost;

  /// No description provided for @recoveryUnreadable.
  ///
  /// In fr, this message translates to:
  /// **'Le fichier de données est illisible. Il est abîmé, ou sa clé de chiffrement a changé.'**
  String get recoveryUnreadable;

  /// No description provided for @recoveryOptions.
  ///
  /// In fr, this message translates to:
  /// **'Vous pouvez restaurer un fichier de sauvegarde, ou repartir de zéro. Dans les deux cas, le fichier actuel reste sur l\'appareil, mis de côté.'**
  String get recoveryOptions;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @startOver.
  ///
  /// In fr, this message translates to:
  /// **'Repartir de zéro'**
  String get startOver;

  /// No description provided for @startOverQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Refuge repartira sans aucune donnée. Le fichier actuel sera mis de côté et Refuge ne s\'en servira plus.'**
  String get startOverQuestion;

  /// No description provided for @startOverKeyWarning.
  ///
  /// In fr, this message translates to:
  /// **'Si le trousseau ne répond toujours pas, la clé de chiffrement sera effacée et les données actuelles ne pourront plus jamais être lues.'**
  String get startOverKeyWarning;

  /// No description provided for @recoveryDetail.
  ///
  /// In fr, this message translates to:
  /// **'Détail technique : {error}'**
  String recoveryDetail(String error);

  /// No description provided for @calendar.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier'**
  String get calendar;

  /// No description provided for @calendarHint.
  ///
  /// In fr, this message translates to:
  /// **'Notez aussi les jours sans crise, d\'un geste. Sur plusieurs semaines, vous voyez combien de crises il y a vraiment, et si ça s\'améliore.'**
  String get calendarHint;

  /// No description provided for @todayQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Et aujourd\'hui ?'**
  String get todayQuestion;

  /// No description provided for @markGood.
  ///
  /// In fr, this message translates to:
  /// **'Ça va'**
  String get markGood;

  /// No description provided for @markHard.
  ///
  /// In fr, this message translates to:
  /// **'Difficile'**
  String get markHard;

  /// No description provided for @markCrisis.
  ///
  /// In fr, this message translates to:
  /// **'Une crise'**
  String get markCrisis;

  /// No description provided for @legendGood.
  ///
  /// In fr, this message translates to:
  /// **'Ça allait'**
  String get legendGood;

  /// No description provided for @legendHard.
  ///
  /// In fr, this message translates to:
  /// **'Difficile, sans crise'**
  String get legendHard;

  /// No description provided for @legendCrisis.
  ///
  /// In fr, this message translates to:
  /// **'Crises'**
  String get legendCrisis;

  /// No description provided for @clearDay.
  ///
  /// In fr, this message translates to:
  /// **'Effacer ce jour'**
  String get clearDay;

  /// No description provided for @findWords.
  ///
  /// In fr, this message translates to:
  /// **'Trouver le mot avec la roue'**
  String get findWords;

  /// No description provided for @whatYouFelt.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous ressentiez'**
  String get whatYouFelt;

  /// No description provided for @wheelPickFamily.
  ///
  /// In fr, this message translates to:
  /// **'Quelle famille d\'émotions est la plus proche de ce que vous ressentez ? Si vous hésitez, choisissez au hasard, vous pourrez revenir en arrière.'**
  String get wheelPickFamily;

  /// No description provided for @wheelPickWord.
  ///
  /// In fr, this message translates to:
  /// **'Quel mot colle le mieux ? Vous pouvez en choisir plusieurs, dans plusieurs familles. Le centre garde le mot général.'**
  String get wheelPickWord;

  /// No description provided for @allEmotions.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les émotions'**
  String get allEmotions;

  /// No description provided for @noWordBody.
  ///
  /// In fr, this message translates to:
  /// **'Pas de mot ? Partez du corps'**
  String get noWordBody;

  /// No description provided for @noWordBodyHint.
  ///
  /// In fr, this message translates to:
  /// **'Mettre un nom sur une émotion est difficile pour beaucoup de personnes autistes. Noter ce que le corps ressent est déjà une information utile.'**
  String get noWordBodyHint;

  /// No description provided for @sleep.
  ///
  /// In fr, this message translates to:
  /// **'Sommeil'**
  String get sleep;

  /// No description provided for @lastNight.
  ///
  /// In fr, this message translates to:
  /// **'Cette nuit'**
  String get lastNight;

  /// No description provided for @logNight.
  ///
  /// In fr, this message translates to:
  /// **'Noter ma nuit'**
  String get logNight;

  /// No description provided for @sleepDiary.
  ///
  /// In fr, this message translates to:
  /// **'Journal du sommeil'**
  String get sleepDiary;

  /// No description provided for @sleepEntryHint.
  ///
  /// In fr, this message translates to:
  /// **'À remplir le matin, de mémoire. Des estimations suffisent, inutile de regarder l\'heure pendant la nuit.'**
  String get sleepEntryHint;

  /// No description provided for @nightEndingOn.
  ///
  /// In fr, this message translates to:
  /// **'Nuit qui se termine le {date}'**
  String nightEndingOn(String date);

  /// No description provided for @bedAndWake.
  ///
  /// In fr, this message translates to:
  /// **'Coucher et lever'**
  String get bedAndWake;

  /// No description provided for @wentToBed.
  ///
  /// In fr, this message translates to:
  /// **'Couché(e) à'**
  String get wentToBed;

  /// No description provided for @gotUp.
  ///
  /// In fr, this message translates to:
  /// **'Levé(e) à'**
  String get gotUp;

  /// No description provided for @timeInBed.
  ///
  /// In fr, this message translates to:
  /// **'{duration} au lit'**
  String timeInBed(String duration);

  /// No description provided for @timeToFallAsleep.
  ///
  /// In fr, this message translates to:
  /// **'Temps pour vous endormir'**
  String get timeToFallAsleep;

  /// No description provided for @latencyUnder10.
  ///
  /// In fr, this message translates to:
  /// **'Moins de 10 min'**
  String get latencyUnder10;

  /// No description provided for @latency10to20.
  ///
  /// In fr, this message translates to:
  /// **'10 à 20 min'**
  String get latency10to20;

  /// No description provided for @latency20to40.
  ///
  /// In fr, this message translates to:
  /// **'20 à 40 min'**
  String get latency20to40;

  /// No description provided for @latency40to60.
  ///
  /// In fr, this message translates to:
  /// **'40 min à 1 h'**
  String get latency40to60;

  /// No description provided for @latency60to90.
  ///
  /// In fr, this message translates to:
  /// **'1 h à 1 h 30'**
  String get latency60to90;

  /// No description provided for @latencyOver90.
  ///
  /// In fr, this message translates to:
  /// **'Plus de 1 h 30'**
  String get latencyOver90;

  /// No description provided for @nightAwakenings.
  ///
  /// In fr, this message translates to:
  /// **'Réveils pendant la nuit'**
  String get nightAwakenings;

  /// No description provided for @threeOrMore.
  ///
  /// In fr, this message translates to:
  /// **'3 ou plus'**
  String get threeOrMore;

  /// No description provided for @sleepQuality.
  ///
  /// In fr, this message translates to:
  /// **'Qualité de la nuit'**
  String get sleepQuality;

  /// No description provided for @sleepQualityLow.
  ///
  /// In fr, this message translates to:
  /// **'Très mauvaise'**
  String get sleepQualityLow;

  /// No description provided for @sleepQualityHigh.
  ///
  /// In fr, this message translates to:
  /// **'Très bonne'**
  String get sleepQualityHigh;

  /// No description provided for @nightLine.
  ///
  /// In fr, this message translates to:
  /// **'{bed} à {wake}, environ {asleep} de sommeil, qualité {quality}/10'**
  String nightLine(String bed, String wake, String asleep, int quality);

  /// No description provided for @sleepIntro.
  ///
  /// In fr, this message translates to:
  /// **'Noter ses nuits pendant deux semaines est la première étape de la thérapie cognitive et comportementale de l\'insomnie (TCC-I), le traitement recommandé en premier contre l\'insomnie chronique. Le journal montre vos vrais horaires, qui sont souvent différents de l\'impression qu\'on en a.'**
  String get sleepIntro;

  /// No description provided for @lastTwoWeeks.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{La dernière nuit notée} other{Les {count} dernières nuits notées}}'**
  String lastTwoWeeks(int count);

  /// No description provided for @sleepAverages.
  ///
  /// In fr, this message translates to:
  /// **'En moyenne {inBed} au lit, environ {asleep} de sommeil, qualité {quality}/10.'**
  String sleepAverages(String inBed, String asleep, String quality);

  /// No description provided for @slowNights.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 nuit} other{{count} nuits}} avec plus de 20 minutes pour vous endormir.'**
  String slowNights(int count);

  /// No description provided for @sleepAndCrises.
  ///
  /// In fr, this message translates to:
  /// **'Sommeil et crises'**
  String get sleepAndCrises;

  /// No description provided for @sleepBeforeCrisis.
  ///
  /// In fr, this message translates to:
  /// **'Qualité moyenne des nuits avant un jour de crise {before}/10 ({beforeCount} nuits). Les autres nuits {other}/10 ({otherCount} nuits).'**
  String sleepBeforeCrisis(
    String before,
    int beforeCount,
    String other,
    int otherCount,
  );

  /// No description provided for @sleepTips.
  ///
  /// In fr, this message translates to:
  /// **'Ce que conseille la TCC de l\'insomnie'**
  String get sleepTips;

  /// No description provided for @sleepTipGetUp.
  ///
  /// In fr, this message translates to:
  /// **'Si vous ne dormez pas au bout d\'environ 20 minutes, levez-vous, faites quelque chose de calme dans la pénombre, et revenez au lit quand le sommeil arrive.'**
  String get sleepTipGetUp;

  /// No description provided for @sleepTipBedForSleep.
  ///
  /// In fr, this message translates to:
  /// **'Gardez le lit pour dormir. Pas d\'écran, de travail ni de ruminations au lit.'**
  String get sleepTipBedForSleep;

  /// No description provided for @sleepTipSameTime.
  ///
  /// In fr, this message translates to:
  /// **'Levez-vous à la même heure tous les jours, week-end compris, même après une mauvaise nuit.'**
  String get sleepTipSameTime;

  /// No description provided for @sleepTipNaps.
  ///
  /// In fr, this message translates to:
  /// **'Si vous faites une sieste, gardez-la courte et en début d\'après-midi.'**
  String get sleepTipNaps;

  /// No description provided for @sleepTipRestriction.
  ///
  /// In fr, this message translates to:
  /// **'La restriction du temps passé au lit est très efficace, mais elle se fait avec un professionnel, car elle fatigue beaucoup au début et ne convient pas à tout le monde.'**
  String get sleepTipRestriction;

  /// No description provided for @noNightYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune nuit notée.'**
  String get noNightYet;

  /// No description provided for @problemSolving.
  ///
  /// In fr, this message translates to:
  /// **'Résoudre un problème'**
  String get problemSolving;

  /// No description provided for @solveProblem.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get solveProblem;

  /// No description provided for @problems.
  ///
  /// In fr, this message translates to:
  /// **'Problèmes'**
  String get problems;

  /// No description provided for @thoughtRecords.
  ///
  /// In fr, this message translates to:
  /// **'Fiches de pensées'**
  String get thoughtRecords;

  /// No description provided for @problemCardHint.
  ///
  /// In fr, this message translates to:
  /// **'Quand le problème est réel (une démarche, un conflit, une décision) et pas une pensée à examiner.'**
  String get problemCardHint;

  /// No description provided for @problemIntro.
  ///
  /// In fr, this message translates to:
  /// **'Cinq étapes, à faire à votre rythme. Vous pouvez enregistrer à tout moment et revenir plus tard.'**
  String get problemIntro;

  /// No description provided for @problemStepDefine.
  ///
  /// In fr, this message translates to:
  /// **'Définir le problème'**
  String get problemStepDefine;

  /// No description provided for @problemField.
  ///
  /// In fr, this message translates to:
  /// **'Le problème'**
  String get problemField;

  /// No description provided for @problemFieldHint.
  ///
  /// In fr, this message translates to:
  /// **'Le plus concret possible. Qui, quoi, quand.'**
  String get problemFieldHint;

  /// No description provided for @goalField.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous voulez obtenir'**
  String get goalField;

  /// No description provided for @goalFieldHint.
  ///
  /// In fr, this message translates to:
  /// **'Un résultat que vous pourrez constater, par exemple « avoir rappelé la CAF avant vendredi ».'**
  String get goalFieldHint;

  /// No description provided for @problemStepOptions.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les solutions'**
  String get problemStepOptions;

  /// No description provided for @problemStepOptionsHint.
  ///
  /// In fr, this message translates to:
  /// **'Notez tout ce qui vient, même ce qui paraît impossible ou bizarre. On trie après.'**
  String get problemStepOptionsHint;

  /// No description provided for @optionN.
  ///
  /// In fr, this message translates to:
  /// **'Solution {n}'**
  String optionN(int n);

  /// No description provided for @addOption.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une solution'**
  String get addOption;

  /// No description provided for @problemStepWeigh.
  ///
  /// In fr, this message translates to:
  /// **'Peser et choisir'**
  String get problemStepWeigh;

  /// No description provided for @problemStepWeighHint.
  ///
  /// In fr, this message translates to:
  /// **'Pour chaque solution, le pour et le contre, puis choisissez celle qui vous paraît la plus faisable. Elle n\'a pas besoin d\'être parfaite.'**
  String get problemStepWeighHint;

  /// No description provided for @pros.
  ///
  /// In fr, this message translates to:
  /// **'Pour'**
  String get pros;

  /// No description provided for @cons.
  ///
  /// In fr, this message translates to:
  /// **'Contre'**
  String get cons;

  /// No description provided for @chosenOption.
  ///
  /// In fr, this message translates to:
  /// **'Solution choisie'**
  String get chosenOption;

  /// No description provided for @problemStepPlan.
  ///
  /// In fr, this message translates to:
  /// **'Le plan'**
  String get problemStepPlan;

  /// No description provided for @planField.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous allez faire'**
  String get planField;

  /// No description provided for @planFieldHint.
  ///
  /// In fr, this message translates to:
  /// **'Le premier petit pas, et quand. Par exemple « mardi 10 h, écrire le mail ».'**
  String get planFieldHint;

  /// No description provided for @problemStepReview.
  ///
  /// In fr, this message translates to:
  /// **'Le bilan'**
  String get problemStepReview;

  /// No description provided for @problemStepReviewHint.
  ///
  /// In fr, this message translates to:
  /// **'Après avoir essayé. Si ça n\'a pas marché, revenez à l\'étape 3 et prenez une autre solution.'**
  String get problemStepReviewHint;

  /// No description provided for @outcomeField.
  ///
  /// In fr, this message translates to:
  /// **'Comment ça s\'est passé'**
  String get outcomeField;

  /// No description provided for @solvedField.
  ///
  /// In fr, this message translates to:
  /// **'Le problème est-il réglé ?'**
  String get solvedField;

  /// No description provided for @solvedLow.
  ///
  /// In fr, this message translates to:
  /// **'Pas du tout'**
  String get solvedLow;

  /// No description provided for @solvedHigh.
  ///
  /// In fr, this message translates to:
  /// **'Complètement'**
  String get solvedHigh;

  /// No description provided for @solvedScore.
  ///
  /// In fr, this message translates to:
  /// **'réglé à {score}/10'**
  String solvedScore(int score);

  /// No description provided for @deleteProblemQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce problème ?'**
  String get deleteProblemQuestion;

  /// No description provided for @reportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Résumé pour un professionnel'**
  String get reportTitle;

  /// No description provided for @reportIntro.
  ///
  /// In fr, this message translates to:
  /// **'Un PDF à montrer ou à envoyer à votre médecin, psychologue ou psychiatre. Il reprend les questionnaires, les crises, le calendrier, le sommeil et les activités sur la période choisie. Les fiches de pensées, les problèmes et les notes d\'auto-compassion n\'y sont pas.'**
  String get reportIntro;

  /// No description provided for @reportPeriodTitle.
  ///
  /// In fr, this message translates to:
  /// **'Période'**
  String get reportPeriodTitle;

  /// No description provided for @lastMonths.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le dernier mois} other{{count} derniers mois}}'**
  String lastMonths(int count);

  /// No description provided for @reportIncludeNotes.
  ///
  /// In fr, this message translates to:
  /// **'Inclure les notes écrites des crises'**
  String get reportIncludeNotes;

  /// No description provided for @reportIncludeNotesHint.
  ///
  /// In fr, this message translates to:
  /// **'La situation, les signes, ce qui a aidé et ce qui a aggravé. Sinon, seuls les choix cochés apparaissent.'**
  String get reportIncludeNotesHint;

  /// No description provided for @reportPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Le PDF n\'est pas chiffré. Envoyez-le seulement à quelqu\'un en qui vous avez confiance.'**
  String get reportPrivacy;

  /// No description provided for @reportShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager le PDF'**
  String get reportShare;

  /// No description provided for @reportSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer le PDF'**
  String get reportSave;

  /// No description provided for @reportPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Du {from} au {to}'**
  String reportPeriod(String from, String to);

  /// No description provided for @reportDisclaimer.
  ///
  /// In fr, this message translates to:
  /// **'Notes personnelles tenues avec l\'application Refuge. Ce ne sont pas des données cliniques. Les questionnaires sont des outils de dépistage et ne posent pas de diagnostic.'**
  String get reportDisclaimer;

  /// No description provided for @reportQuestionnaires.
  ///
  /// In fr, this message translates to:
  /// **'Questionnaires'**
  String get reportQuestionnaires;

  /// No description provided for @reportNothing.
  ///
  /// In fr, this message translates to:
  /// **'Rien de noté sur cette période.'**
  String get reportNothing;

  /// No description provided for @reportDate.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get reportDate;

  /// No description provided for @reportQuestionnaire.
  ///
  /// In fr, this message translates to:
  /// **'Questionnaire'**
  String get reportQuestionnaire;

  /// No description provided for @reportScore.
  ///
  /// In fr, this message translates to:
  /// **'Score'**
  String get reportScore;

  /// No description provided for @reportAboveThreshold.
  ///
  /// In fr, this message translates to:
  /// **'au-dessus du seuil'**
  String get reportAboveThreshold;

  /// No description provided for @reportBelowThreshold.
  ///
  /// In fr, this message translates to:
  /// **'sous le seuil'**
  String get reportBelowThreshold;

  /// No description provided for @reportPhq9Item9.
  ///
  /// In fr, this message translates to:
  /// **'PHQ-9, question 9 (pensées de mort ou de se faire du mal) : réponse non nulle le {dates}.'**
  String reportPhq9Item9(String dates);

  /// No description provided for @reportCrisesAndDays.
  ///
  /// In fr, this message translates to:
  /// **'Crises et calendrier'**
  String get reportCrisesAndDays;

  /// No description provided for @reportCrisisCounts.
  ///
  /// In fr, this message translates to:
  /// **'{total, plural, =0{Aucune crise} =1{1 crise} other{{total} crises}} (meltdown {meltdowns}, shutdown {shutdowns}) sur {days, plural, =0{aucun jour} =1{1 jour} other{{days} jours}}. Jours notés sans crise : {good} où ça allait, {hard} difficiles.'**
  String reportCrisisCounts(
    int total,
    int meltdowns,
    int shutdowns,
    int days,
    int good,
    int hard,
  );

  /// No description provided for @reportMonth.
  ///
  /// In fr, this message translates to:
  /// **'Mois'**
  String get reportMonth;

  /// No description provided for @reportTopTriggers.
  ///
  /// In fr, this message translates to:
  /// **'Déclencheurs les plus fréquents'**
  String get reportTopTriggers;

  /// No description provided for @reportTopFeelings.
  ///
  /// In fr, this message translates to:
  /// **'Émotions et sensations les plus fréquentes'**
  String get reportTopFeelings;

  /// No description provided for @reportCrisisList.
  ///
  /// In fr, this message translates to:
  /// **'Liste des crises'**
  String get reportCrisisList;

  /// No description provided for @reportKind.
  ///
  /// In fr, this message translates to:
  /// **'Type'**
  String get reportKind;

  /// No description provided for @reportLoadFatigue.
  ///
  /// In fr, this message translates to:
  /// **'Charge / fatigue (0-10)'**
  String get reportLoadFatigue;

  /// No description provided for @reportCrisisNotes.
  ///
  /// In fr, this message translates to:
  /// **'Notes des crises'**
  String get reportCrisisNotes;

  /// No description provided for @reportSleepSummary.
  ///
  /// In fr, this message translates to:
  /// **'{nights, plural, =1{1 nuit notée} other{{nights} nuits notées}}. Coucher moyen {bed}, lever moyen {wake}, {inBed} au lit, environ {asleep} de sommeil, qualité moyenne {quality}/10.'**
  String reportSleepSummary(
    int nights,
    String bed,
    String wake,
    String inBed,
    String asleep,
    String quality,
  );

  /// No description provided for @reportSleepDifficulties.
  ///
  /// In fr, this message translates to:
  /// **'Endormissement de plus de 20 minutes : {slow, plural, =0{aucune nuit} =1{1 nuit} other{{slow} nuits}}. Deux réveils ou plus : {woken, plural, =0{aucune nuit} =1{1 nuit} other{{woken} nuits}}.'**
  String reportSleepDifficulties(int slow, int woken);

  /// No description provided for @reportActivities.
  ///
  /// In fr, this message translates to:
  /// **'{done, plural, =0{Aucune activité faite} =1{1 activité faite} other{{done} activités faites}} sur {planned} prévues.'**
  String reportActivities(int done, int planned);

  /// No description provided for @reportFooter.
  ///
  /// In fr, this message translates to:
  /// **'Document créé par l\'utilisateur avec Refuge, une application d\'auto-assistance qui n\'est pas un dispositif médical.'**
  String get reportFooter;

  /// No description provided for @reportLevel.
  ///
  /// In fr, this message translates to:
  /// **'Niveau'**
  String get reportLevel;

  /// No description provided for @reportTriggers.
  ///
  /// In fr, this message translates to:
  /// **'Déclencheurs'**
  String get reportTriggers;

  /// No description provided for @reportFeelings.
  ///
  /// In fr, this message translates to:
  /// **'Émotions et sensations'**
  String get reportFeelings;

  /// No description provided for @muscleGroupOf.
  ///
  /// In fr, this message translates to:
  /// **'Groupe {number} sur {count}'**
  String muscleGroupOf(int number, int count);

  /// No description provided for @tenseNow.
  ///
  /// In fr, this message translates to:
  /// **'Contractez'**
  String get tenseNow;

  /// No description provided for @releaseNow.
  ///
  /// In fr, this message translates to:
  /// **'Relâchez'**
  String get releaseNow;

  /// No description provided for @releaseHint.
  ///
  /// In fr, this message translates to:
  /// **'Laissez aller d\'un coup. Remarquez la différence entre la tension et la détente.'**
  String get releaseHint;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @exposure.
  ///
  /// In fr, this message translates to:
  /// **'Exposition graduée'**
  String get exposure;

  /// No description provided for @exposureCardHint.
  ///
  /// In fr, this message translates to:
  /// **'Quand une peur vous fait éviter des situations. On les affronte petit à petit, de la plus facile à la plus difficile.'**
  String get exposureCardHint;

  /// No description provided for @newLadder.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle échelle'**
  String get newLadder;

  /// No description provided for @exposureLadders.
  ///
  /// In fr, this message translates to:
  /// **'Échelles d\'exposition'**
  String get exposureLadders;

  /// No description provided for @exposureLadder.
  ///
  /// In fr, this message translates to:
  /// **'Échelle d\'exposition'**
  String get exposureLadder;

  /// No description provided for @stepCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{aucune étape} =1{1 étape} other{{count} étapes}}'**
  String stepCount(int count);

  /// No description provided for @exposureIntro.
  ///
  /// In fr, this message translates to:
  /// **'Listez des situations que vous évitez à cause de cette peur, des plus faciles aux plus difficiles. Pour chacune, notez la peur que vous pensez ressentir, de 0 à 10. Prévoyez au moins une étape facile, autour de 3 sur 10, pour commencer.'**
  String get exposureIntro;

  /// No description provided for @exposureWarning.
  ///
  /// In fr, this message translates to:
  /// **'L\'exposition sert pour une peur trop forte par rapport au danger réel. Elle ne sert pas à vous habituer à une surcharge sensorielle ni à cacher votre autisme. Si une étape vous rapproche d\'un meltdown ou d\'un shutdown, arrêtez et choisissez une étape plus facile. Pour une peur très intense ou liée à un traumatisme, faites-vous accompagner par un professionnel.'**
  String get exposureWarning;

  /// No description provided for @ladderFear.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je crains ou évite'**
  String get ladderFear;

  /// No description provided for @ladderFearHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple : téléphoner à des inconnus.'**
  String get ladderFearHint;

  /// No description provided for @ladderGoal.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je voudrais pouvoir faire'**
  String get ladderGoal;

  /// No description provided for @ladderGoalHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple : appeler moi-même le cabinet médical.'**
  String get ladderGoalHint;

  /// No description provided for @ladderGoalShown.
  ///
  /// In fr, this message translates to:
  /// **'Objectif : {goal}'**
  String ladderGoalShown(String goal);

  /// No description provided for @ladderSteps.
  ///
  /// In fr, this message translates to:
  /// **'Étapes'**
  String get ladderSteps;

  /// No description provided for @ladderStepsHint.
  ///
  /// In fr, this message translates to:
  /// **'Elles seront rangées de la plus facile à la plus difficile.'**
  String get ladderStepsHint;

  /// No description provided for @stepN.
  ///
  /// In fr, this message translates to:
  /// **'Étape {number}'**
  String stepN(int number);

  /// No description provided for @expectedFear.
  ///
  /// In fr, this message translates to:
  /// **'Peur prévue'**
  String get expectedFear;

  /// No description provided for @expectedFearShown.
  ///
  /// In fr, this message translates to:
  /// **'Peur prévue : {fear}/10'**
  String expectedFearShown(int fear);

  /// No description provided for @fearNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune peur'**
  String get fearNone;

  /// No description provided for @fearWorst.
  ///
  /// In fr, this message translates to:
  /// **'La pire possible'**
  String get fearWorst;

  /// No description provided for @addStep.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une étape'**
  String get addStep;

  /// No description provided for @removeStep.
  ///
  /// In fr, this message translates to:
  /// **'Retirer l\'étape'**
  String get removeStep;

  /// No description provided for @deleteLadderQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette échelle et tous ses essais ?'**
  String get deleteLadderQuestion;

  /// No description provided for @exposureHowTo.
  ///
  /// In fr, this message translates to:
  /// **'Commencez par l\'étape la plus facile. Avant, notez ce que vous craignez qu\'il arrive. Restez dans la situation sans fuir et sans vos protections (garder le téléphone en main, partir avant la fin, vous faire accompagner...), assez longtemps pour vérifier si votre crainte se réalise. Après, notez ce qui s\'est vraiment passé. Refaites la même étape plusieurs fois, et passez à la suivante quand elle vous paraît faisable.'**
  String get exposureHowTo;

  /// No description provided for @noStepYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucune étape. Modifiez l\'échelle pour en ajouter.'**
  String get noStepYet;

  /// No description provided for @attemptCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{pas encore essayée} =1{1 essai} other{{count} essais}}'**
  String attemptCount(int count);

  /// No description provided for @lastPeakFear.
  ///
  /// In fr, this message translates to:
  /// **'peur max la dernière fois : {fear}/10'**
  String lastPeakFear(int fear);

  /// No description provided for @exposureStep.
  ///
  /// In fr, this message translates to:
  /// **'Étape'**
  String get exposureStep;

  /// No description provided for @newAttempt.
  ///
  /// In fr, this message translates to:
  /// **'Noter un essai'**
  String get newAttempt;

  /// No description provided for @attempts.
  ///
  /// In fr, this message translates to:
  /// **'Essais'**
  String get attempts;

  /// No description provided for @noAttemptYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun essai pour l\'instant.'**
  String get noAttemptYet;

  /// No description provided for @fearBeforeShort.
  ///
  /// In fr, this message translates to:
  /// **'avant : {fear}/10'**
  String fearBeforeShort(int fear);

  /// No description provided for @fearPeakShort.
  ///
  /// In fr, this message translates to:
  /// **'max : {fear}/10'**
  String fearPeakShort(int fear);

  /// No description provided for @fearAfterShort.
  ///
  /// In fr, this message translates to:
  /// **'fin : {fear}/10'**
  String fearAfterShort(int fear);

  /// No description provided for @attempt.
  ///
  /// In fr, this message translates to:
  /// **'Essai'**
  String get attempt;

  /// No description provided for @attemptBefore.
  ///
  /// In fr, this message translates to:
  /// **'Avant'**
  String get attemptBefore;

  /// No description provided for @attemptExpectation.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je crains qu\'il arrive'**
  String get attemptExpectation;

  /// No description provided for @attemptExpectationHint.
  ///
  /// In fr, this message translates to:
  /// **'Soyez précis : qu\'est-ce qui se passerait, et à quel point en êtes-vous sûr(e) ?'**
  String get attemptExpectationHint;

  /// No description provided for @fearBefore.
  ///
  /// In fr, this message translates to:
  /// **'Peur avant de commencer'**
  String get fearBefore;

  /// No description provided for @attemptAfter.
  ///
  /// In fr, this message translates to:
  /// **'Après'**
  String get attemptAfter;

  /// No description provided for @fearPeak.
  ///
  /// In fr, this message translates to:
  /// **'Peur la plus forte pendant l\'essai'**
  String get fearPeak;

  /// No description provided for @fearAfter.
  ///
  /// In fr, this message translates to:
  /// **'Peur à la fin'**
  String get fearAfter;

  /// No description provided for @attemptOutcome.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui s\'est passé'**
  String get attemptOutcome;

  /// No description provided for @attemptOutcomeHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous craigniez est-il arrivé ? Qu\'en retenez-vous ?'**
  String get attemptOutcomeHint;

  /// No description provided for @deleteAttemptQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cet essai ?'**
  String get deleteAttemptQuestion;

  /// No description provided for @selfCompassion.
  ///
  /// In fr, this message translates to:
  /// **'Auto-compassion'**
  String get selfCompassion;

  /// No description provided for @compassionCardHint.
  ///
  /// In fr, this message translates to:
  /// **'Après une crise ou un moment où vous vous en voulez. Vous vous écrivez comme vous écririez à un ami.'**
  String get compassionCardHint;

  /// No description provided for @compassionWrite.
  ///
  /// In fr, this message translates to:
  /// **'Écrire'**
  String get compassionWrite;

  /// No description provided for @compassionNotes.
  ///
  /// In fr, this message translates to:
  /// **'Notes d\'auto-compassion'**
  String get compassionNotes;

  /// No description provided for @compassionIntro.
  ///
  /// In fr, this message translates to:
  /// **'Il arrive qu\'on se parle plus durement qu\'on ne parlerait à un ami. Cet exercice propose de vous écrire comme vous lui écririez. Rien n\'est obligatoire, et vous pouvez enregistrer à tout moment pour revenir plus tard.'**
  String get compassionIntro;

  /// No description provided for @compassionWarningTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avant de commencer'**
  String get compassionWarningTitle;

  /// No description provided for @compassionWarning.
  ///
  /// In fr, this message translates to:
  /// **'Cet exercice peut faire remonter des émotions pénibles ou des souvenirs douloureux. C\'est arrivé à plus de la moitié des adultes autistes qui ont suivi un programme d\'auto-compassion, et pour beaucoup la gêne a diminué avec la pratique. Si c\'est trop, arrêtez. Vous pourrez y revenir un autre jour, ou pas du tout. Si vous allez très mal en ce moment ou si vous pensez au suicide, ne le faites pas seul(e). Faites-le avec un professionnel ou une personne de confiance.'**
  String get compassionWarning;

  /// No description provided for @compassionStepEvent.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui s\'est passé'**
  String get compassionStepEvent;

  /// No description provided for @compassionAfterCrisis.
  ///
  /// In fr, this message translates to:
  /// **'Après la crise du {date}'**
  String compassionAfterCrisis(String date);

  /// No description provided for @compassionEvent.
  ///
  /// In fr, this message translates to:
  /// **'Les faits'**
  String get compassionEvent;

  /// No description provided for @compassionEventHint.
  ///
  /// In fr, this message translates to:
  /// **'Sans vous juger, comme une caméra les aurait filmés.'**
  String get compassionEventHint;

  /// No description provided for @blameNow.
  ///
  /// In fr, this message translates to:
  /// **'À quel point vous vous en voulez'**
  String get blameNow;

  /// No description provided for @blameLow.
  ///
  /// In fr, this message translates to:
  /// **'Pas du tout'**
  String get blameLow;

  /// No description provided for @blameHigh.
  ///
  /// In fr, this message translates to:
  /// **'Énormément'**
  String get blameHigh;

  /// No description provided for @compassionStepSelfTalk.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous vous dites'**
  String get compassionStepSelfTalk;

  /// No description provided for @compassionSelfTalk.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je me dis depuis'**
  String get compassionSelfTalk;

  /// No description provided for @compassionSelfTalkHint.
  ///
  /// In fr, this message translates to:
  /// **'Mot pour mot si possible, par exemple « J\'ai tout gâché » ou « Je suis nul(le) ».'**
  String get compassionSelfTalkHint;

  /// No description provided for @compassionStepFriend.
  ///
  /// In fr, this message translates to:
  /// **'Si c\'était arrivé à un ami'**
  String get compassionStepFriend;

  /// No description provided for @compassionStepFriendHint.
  ///
  /// In fr, this message translates to:
  /// **'Imaginez qu\'une personne que vous aimez bien ait vécu exactement la même chose. Si c\'est difficile à imaginer, pensez à ce que vous dirait quelqu\'un qui tient à vous.'**
  String get compassionStepFriendHint;

  /// No description provided for @compassionToFriend.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je lui dirais'**
  String get compassionToFriend;

  /// No description provided for @compassionToFriendHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple « Tu étais épuisé(e) et il y avait trop de bruit. Tu as tenu aussi longtemps que tu as pu. »'**
  String get compassionToFriendHint;

  /// No description provided for @compassionNotAlone.
  ///
  /// In fr, this message translates to:
  /// **'Dans les études, d\'autres adultes autistes décrivent eux aussi une surcharge, puis une perte de contrôle ou un arrêt complet. Vous n\'êtes pas seul(e) à vivre ça.'**
  String get compassionNotAlone;

  /// No description provided for @compassionStepSelf.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous pouvez vous dire'**
  String get compassionStepSelf;

  /// No description provided for @compassionStepSelfHint.
  ///
  /// In fr, this message translates to:
  /// **'Reprenez ce que vous diriez à cet ami et écrivez-le pour vous. Des mots justes suffisent, pas besoin de compliments.'**
  String get compassionStepSelfHint;

  /// No description provided for @compassionToSelf.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je me dis maintenant'**
  String get compassionToSelf;

  /// No description provided for @compassionToSelfHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple « J\'étais épuisé(e) et il y avait trop de bruit. J\'ai tenu aussi longtemps que j\'ai pu. »'**
  String get compassionToSelfHint;

  /// No description provided for @blameAfter.
  ///
  /// In fr, this message translates to:
  /// **'À quel point vous vous en voulez maintenant'**
  String get blameAfter;

  /// No description provided for @compassionBackdraft.
  ///
  /// In fr, this message translates to:
  /// **'C\'est plus fort qu\'au début. Cela arrive avec cet exercice, et ce n\'est pas un échec. Laissez-le pour aujourd\'hui. Il y a de quoi redescendre dans l\'onglet Apaiser.'**
  String get compassionBackdraft;

  /// No description provided for @deleteCompassionQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cette note ?'**
  String get deleteCompassionQuestion;

  /// No description provided for @afterCrisisTitle.
  ///
  /// In fr, this message translates to:
  /// **'Après la crise'**
  String get afterCrisisTitle;

  /// No description provided for @afterCrisisBody.
  ///
  /// In fr, this message translates to:
  /// **'Si vous vous en voulez depuis votre dernière crise, un exercice court propose de vous écrire comme vous écririez à un ami. Il peut remuer. À faire quand vous êtes reposé(e), ou pas du tout. La note sera rangée dans l\'onglet Pensées.'**
  String get afterCrisisBody;

  /// No description provided for @afterCrisisTry.
  ///
  /// In fr, this message translates to:
  /// **'Essayer'**
  String get afterCrisisTry;

  /// No description provided for @notThisTime.
  ///
  /// In fr, this message translates to:
  /// **'Pas cette fois'**
  String get notThisTime;

  /// No description provided for @imaginedPlace.
  ///
  /// In fr, this message translates to:
  /// **'Lieu sûr imaginé'**
  String get imaginedPlace;

  /// No description provided for @imaginedPlaceEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Un endroit, réel ou inventé, où vous vous sentez en sécurité, décrit avec vos sens. Préparez-le au calme et allez-y quelques fois avant d\'en avoir besoin, pour qu\'il revienne plus facilement pendant une crise.'**
  String get imaginedPlaceEmpty;

  /// No description provided for @imaginedPlaceReady.
  ///
  /// In fr, this message translates to:
  /// **'Allez-y de temps en temps quand vous allez bien. Il s\'ouvre aussi depuis votre plan de crise.'**
  String get imaginedPlaceReady;

  /// No description provided for @goThere.
  ///
  /// In fr, this message translates to:
  /// **'Y aller'**
  String get goThere;

  /// No description provided for @describePlace.
  ///
  /// In fr, this message translates to:
  /// **'Le décrire'**
  String get describePlace;

  /// No description provided for @editPlace.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get editPlace;

  /// No description provided for @goToImaginedPlace.
  ///
  /// In fr, this message translates to:
  /// **'Aller dans mon lieu sûr'**
  String get goToImaginedPlace;

  /// No description provided for @placeEditIntro.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un endroit calme, réel ou inventé : une pièce, une plage, une forêt, un lieu qui n\'existe pas. Décrivez ce que vous y percevez avec chaque sens, en phrases courtes. Environ 4 % des gens ne voient pas d\'images dans leur tête. Si c\'est votre cas, passez par les sons, le toucher ou ce que vous savez de l\'endroit. Chaque champ peut rester vide.'**
  String get placeEditIntro;

  /// No description provided for @placeWarningTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avant de commencer'**
  String get placeWarningTitle;

  /// No description provided for @placeWarning.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un lieu qui n\'est lié à aucun souvenir pénible, de préférence sans personne d\'autre. Chez des personnes qui ont vécu un traumatisme, le lieu peut se troubler et faire remonter des souvenirs. Si cela arrive, ouvrez les yeux et arrêtez. Il y a de quoi redescendre dans l\'onglet Apaiser. Pour un trauma, voyez un professionnel formé.'**
  String get placeWarning;

  /// No description provided for @placeName.
  ///
  /// In fr, this message translates to:
  /// **'Son nom'**
  String get placeName;

  /// No description provided for @placeNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Un mot pour le retrouver, par exemple « la cabane ».'**
  String get placeNameHint;

  /// No description provided for @placeSight.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je vois'**
  String get placeSight;

  /// No description provided for @placeSightHint.
  ///
  /// In fr, this message translates to:
  /// **'Les couleurs, la lumière, les formes autour de moi.'**
  String get placeSightHint;

  /// No description provided for @placeSound.
  ///
  /// In fr, this message translates to:
  /// **'Ce que j\'entends'**
  String get placeSound;

  /// No description provided for @placeSoundHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple la pluie sur le toit, le vent, ou le silence.'**
  String get placeSoundHint;

  /// No description provided for @placeTouch.
  ///
  /// In fr, this message translates to:
  /// **'Ce que je sens sur ma peau'**
  String get placeTouch;

  /// No description provided for @placeTouchHint.
  ///
  /// In fr, this message translates to:
  /// **'La température, le sol sous mes pieds, un plaid, l\'air.'**
  String get placeTouchHint;

  /// No description provided for @placeSmell.
  ///
  /// In fr, this message translates to:
  /// **'Les odeurs'**
  String get placeSmell;

  /// No description provided for @placeSmellHint.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple le bois, l\'herbe, le pain.'**
  String get placeSmellHint;

  /// No description provided for @placeGoThere.
  ///
  /// In fr, this message translates to:
  /// **'Vous allez dans votre lieu sûr. Lisez chaque étape, puis fermez les yeux si vous voulez et restez-y un moment avant de passer à la suite.'**
  String get placeGoThere;

  /// No description provided for @placeGoTo.
  ///
  /// In fr, this message translates to:
  /// **'Vous allez dans votre lieu : {name}. Lisez chaque étape, puis fermez les yeux si vous voulez et restez-y un moment avant de passer à la suite.'**
  String placeGoTo(String name);

  /// No description provided for @placeYouSee.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous voyez'**
  String get placeYouSee;

  /// No description provided for @placeYouHear.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous entendez'**
  String get placeYouHear;

  /// No description provided for @placeYouFeel.
  ///
  /// In fr, this message translates to:
  /// **'Sur votre peau'**
  String get placeYouFeel;

  /// No description provided for @placeYouSmell.
  ///
  /// In fr, this message translates to:
  /// **'Les odeurs'**
  String get placeYouSmell;

  /// No description provided for @placeStay.
  ///
  /// In fr, this message translates to:
  /// **'Restez-y aussi longtemps que vous voulez. Si le lieu devient désagréable, ouvrez les yeux et revenez ici.'**
  String get placeStay;

  /// No description provided for @placeNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get placeNext;

  /// No description provided for @placeDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get placeDone;

  /// No description provided for @selfMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages pour moi'**
  String get selfMessages;

  /// No description provided for @mySelfMessages.
  ///
  /// In fr, this message translates to:
  /// **'Mes messages'**
  String get mySelfMessages;

  /// No description provided for @selfMessagesIntro.
  ///
  /// In fr, this message translates to:
  /// **'Pendant une crise, les mêmes pensées tournent en boucle et le recul disparaît. Un jour calme, écrivez, enregistrez ou filmez ce que vous aurez besoin d\'entendre à ce moment-là. Pendant la crise, ils s\'ouvrent depuis le plan, un par un, dans l\'ordre de cette liste.'**
  String get selfMessagesIntro;

  /// No description provided for @selfMessagesIdeas.
  ///
  /// In fr, this message translates to:
  /// **'Quelques idées : « Ce que j\'ai perçu n\'est pas forcément la réalité. » « Je n\'ai rien à régler maintenant. » « Ça passe toujours, même si je n\'y crois pas sur le moment. » « Je relirai la situation demain, reposé(e). »'**
  String get selfMessagesIdeas;

  /// No description provided for @selfMessagesLoopTitle.
  ///
  /// In fr, this message translates to:
  /// **'Une fois, pas en boucle'**
  String get selfMessagesLoopTitle;

  /// No description provided for @selfMessagesLoop.
  ///
  /// In fr, this message translates to:
  /// **'Lisez ou écoutez vos messages une fois, puis passez à ce que dit votre plan. Les rejouer sans arrêt pour se rassurer entretient l\'anxiété au lieu de la calmer. Si vous vous surprenez à le faire, fermez l\'écran et changez d\'activité.'**
  String get selfMessagesLoop;

  /// No description provided for @noSelfMessage.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message pour l\'instant.'**
  String get noSelfMessage;

  /// No description provided for @reorderHint.
  ///
  /// In fr, this message translates to:
  /// **'Faites glisser un message pour changer l\'ordre.'**
  String get reorderHint;

  /// No description provided for @addTextMessage.
  ///
  /// In fr, this message translates to:
  /// **'Écrire'**
  String get addTextMessage;

  /// No description provided for @addAudioMessage.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer ma voix'**
  String get addAudioMessage;

  /// No description provided for @addVideoMessage.
  ///
  /// In fr, this message translates to:
  /// **'Me filmer'**
  String get addVideoMessage;

  /// No description provided for @textMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message écrit'**
  String get textMessage;

  /// No description provided for @audioMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message audio'**
  String get audioMessage;

  /// No description provided for @videoMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message vidéo'**
  String get videoMessage;

  /// No description provided for @selfMessageBody.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get selfMessageBody;

  /// No description provided for @selfMessageBodyHint.
  ///
  /// In fr, this message translates to:
  /// **'Court, avec des mots simples, comme si vous parliez à vous-même au pire moment.'**
  String get selfMessageBodyHint;

  /// No description provided for @selfMessageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get selfMessageTitle;

  /// No description provided for @selfMessageTitleHint.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif. S\'affiche sous l\'enregistrement pendant la crise.'**
  String get selfMessageTitleHint;

  /// No description provided for @deleteSelfMessageQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce message ?'**
  String get deleteSelfMessageQuestion;

  /// No description provided for @stopRecording.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter'**
  String get stopRecording;

  /// No description provided for @recordAgain.
  ///
  /// In fr, this message translates to:
  /// **'Recommencer'**
  String get recordAgain;

  /// No description provided for @filmAgain.
  ///
  /// In fr, this message translates to:
  /// **'Refilmer'**
  String get filmAgain;

  /// No description provided for @switchCamera.
  ///
  /// In fr, this message translates to:
  /// **'Changer de caméra'**
  String get switchCamera;

  /// No description provided for @recordLimit.
  ///
  /// In fr, this message translates to:
  /// **'{minutes, plural, =1{1 minute au plus.} other{{minutes} minutes au plus.}}'**
  String recordLimit(int minutes);

  /// No description provided for @microphoneDenied.
  ///
  /// In fr, this message translates to:
  /// **'Refuge n\'a pas accès au micro. Autorisez-le dans les réglages.'**
  String get microphoneDenied;

  /// No description provided for @cameraDenied.
  ///
  /// In fr, this message translates to:
  /// **'Refuge n\'a pas accès à la caméra ou au micro. Autorisez-les dans les réglages.'**
  String get cameraDenied;

  /// No description provided for @noCamera.
  ///
  /// In fr, this message translates to:
  /// **'Aucune caméra trouvée.'**
  String get noCamera;

  /// No description provided for @recordingFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'enregistrement n\'a pas marché : {error}'**
  String recordingFailed(String error);

  /// No description provided for @videoUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Les vidéos se lisent sur le téléphone ou dans la version web, pas sur cet ordinateur.'**
  String get videoUnavailable;

  /// No description provided for @play.
  ///
  /// In fr, this message translates to:
  /// **'Lire'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In fr, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @nextMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message suivant'**
  String get nextMessage;

  /// No description provided for @previousMessage.
  ///
  /// In fr, this message translates to:
  /// **'Précédent'**
  String get previousMessage;

  /// No description provided for @messagePosition.
  ///
  /// In fr, this message translates to:
  /// **'{index} sur {count}'**
  String messagePosition(int index, int count);

  /// No description provided for @film.
  ///
  /// In fr, this message translates to:
  /// **'Filmer'**
  String get film;

  /// No description provided for @howItWorks.
  ///
  /// In fr, this message translates to:
  /// **'Comment ça marche'**
  String get howItWorks;

  /// No description provided for @moreInfo.
  ///
  /// In fr, this message translates to:
  /// **'En savoir plus'**
  String get moreInfo;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir ({count})'**
  String seeAll(int count);

  /// No description provided for @seeLess.
  ///
  /// In fr, this message translates to:
  /// **'Voir moins'**
  String get seeLess;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
