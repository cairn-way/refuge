// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Refuge';

  @override
  String get navBreathe => 'Soothe';

  @override
  String get navMeasure => 'Measure';

  @override
  String get navActivities => 'Activities';

  @override
  String get navThoughts => 'Thoughts';

  @override
  String get getHelp => 'Help';

  @override
  String get start => 'Start';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get unsavedQuestion =>
      'Leave without saving? What you just entered will be lost.';

  @override
  String get stay => 'Stay';

  @override
  String get leave => 'Leave';

  @override
  String get done => 'Done';

  @override
  String get history => 'History';

  @override
  String get none => 'None';

  @override
  String storageError(String error) {
    return 'Could not read saved data: $error';
  }

  @override
  String get evidenceStrong => 'Strong evidence';

  @override
  String get evidenceModerate => 'Moderate evidence';

  @override
  String get evidenceLimited => 'Limited evidence';

  @override
  String get evidenceMeasure => 'Validated questionnaire';

  @override
  String get breatheIntro =>
      'Three exercises to lower stress in the moment. Rate your stress before and after. Over the sessions, you will see what the exercise does for you.';

  @override
  String get noBreathingYet => 'No session yet.';

  @override
  String breathingAverage(String change, int count) {
    return 'Your stress changes by $change points on average over $count sessions.';
  }

  @override
  String get breathingAverageNote =>
      'This is how you feel right after the exercise. It says nothing about a lasting effect.';

  @override
  String stressChange(int before, int after) {
    return '$before → $after';
  }

  @override
  String get stressNow => 'Your stress level right now';

  @override
  String get stressLow => 'No stress';

  @override
  String get stressHigh => 'Worst possible';

  @override
  String sessionDone(int minutes, int seconds) {
    return 'Session finished: $minutes min $seconds s.';
  }

  @override
  String get breatheIn => 'Breathe in';

  @override
  String get breatheInAgain => 'A little more';

  @override
  String get breatheOut => 'Breathe out slowly';

  @override
  String get breathingViewCircle => 'Circle';

  @override
  String get breathingViewWave => 'Wave';

  @override
  String get voiceCues => 'Spoken guidance';

  @override
  String get voiceCuesHint =>
      'A voice explains the exercise, then says what to do at each step, so you can do it with your eyes closed. Mind the volume, or use headphones.';

  @override
  String get listenToInstructions => 'Listen to the instructions';

  @override
  String get skipInstructions => 'Skip the instructions';

  @override
  String get vibrateCues => 'Vibrate at each change';

  @override
  String get vibrateCuesBreathing =>
      'One pulse to breathe in, two to breathe out, so you can follow without looking at the screen. Depends on the phone\'s touch feedback setting.';

  @override
  String get vibrateCuesRelaxation =>
      'One pulse to tense, two to release, so you can follow without looking at the screen. Depends on the phone\'s touch feedback setting.';

  @override
  String get stillGuideNote =>
      'Animations are turned off on this device. The screen shows what to do and a countdown, with no moving circle or wave.';

  @override
  String timeLeft(String time) {
    return '$time left';
  }

  @override
  String get finishNow => 'Stop';

  @override
  String get measureIntro =>
      'Validated questionnaires used by doctors. The PHQ-9 and GAD-7 track mood and anxiety over the last two weeks, so there is no point filling them in more often. The AQ-10 helps decide whether to ask for an autism assessment, and you only take it once.';

  @override
  String lastScore(String score, String date) {
    return 'Last score: $score ($date)';
  }

  @override
  String latestScores(String scores) {
    return 'Latest scores, oldest first: $scores';
  }

  @override
  String retakeFrom(String date) {
    return 'You can take it again from $date.';
  }

  @override
  String get fillIn => 'Fill in';

  @override
  String historyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
    );
    return '$_temp0';
  }

  @override
  String get deleteResultQuestion => 'Delete this result?';

  @override
  String get seeResult => 'See result';

  @override
  String severity(String band) {
    return '$band level';
  }

  @override
  String aboveThreshold(int threshold) {
    return 'Your score is $threshold or more. This is the level at which talking to a doctor or psychologist is recommended.';
  }

  @override
  String belowThreshold(int threshold) {
    return 'Your score is below $threshold, the usual threshold for seeking help. If you feel unwell anyway, how you feel counts more than this number. Talk to someone.';
  }

  @override
  String get screeningNotDiagnosis =>
      'This questionnaire is for screening and tracking. It does not make a diagnosis, only a professional can.';

  @override
  String get safetyMessage =>
      'You said you have had thoughts of death or of hurting yourself. You are not alone. In France, 3114 answers 24/7 for free, and you can call just to talk.';

  @override
  String get planActivity => 'Plan';

  @override
  String get activitiesIntro =>
      'When mood drops, we do less, and doing less makes mood drop further. To break the cycle, plan small activities that bring pleasure or a sense of achievement. Do them even if you don\'t feel like it, then rate what they brought you.';

  @override
  String get whatHelped => 'What makes you feel better';

  @override
  String get whatHelpedHint =>
      'Your best rated activities, worth planning again.';

  @override
  String pleasureMastery(int pleasure, int mastery) {
    return 'pleasure $pleasure, achievement $mastery';
  }

  @override
  String get planned => 'To do';

  @override
  String get nothingPlanned =>
      'Nothing planned. Start small, for example a 10-minute walk, calling someone or tidying a drawer.';

  @override
  String plannedLate(String date) {
    return 'Planned for $date';
  }

  @override
  String get markDone => 'Done it';

  @override
  String get doneActivities => 'Done';

  @override
  String get activityTitle => 'Activity';

  @override
  String get activityTitleHint =>
      'Something specific and doable, for example \"walk 10 minutes after lunch\".';

  @override
  String get pleasure => 'Pleasure';

  @override
  String get pleasureHigh => 'Very enjoyable';

  @override
  String get mastery => 'Achievement';

  @override
  String get masteryHigh => 'Very proud of doing it';

  @override
  String get newThoughtRecord => 'New record';

  @override
  String get thoughtsIntro =>
      'A strong emotion often comes with an automatic thought that we take as fact without checking. The record helps you spot it, test it against the facts and find a more accurate thought. The goal is an accurate thought, even if it is not a positive one.';

  @override
  String get noThoughtRecordYet => 'No record yet.';

  @override
  String get thoughtRecord => 'Thought record';

  @override
  String get deleteThoughtRecordQuestion => 'Delete this record?';

  @override
  String get stepWhatHappened => '1. What happened';

  @override
  String get stepExamine => '2. Examine the thought';

  @override
  String get situation => 'Situation';

  @override
  String get situationHint =>
      'Where, when, who with. The facts, as a camera would have filmed them.';

  @override
  String get emotion => 'Emotion';

  @override
  String get emotionHint =>
      'One word, for example sadness, anger, fear, shame, guilt…';

  @override
  String get intensity => 'Emotion intensity';

  @override
  String get intensityHigh => 'Strongest possible';

  @override
  String get automaticThought => 'Automatic thought';

  @override
  String get automaticThoughtHint =>
      'What went through your mind at that moment, word for word if you can.';

  @override
  String get evidenceFor => 'What supports this thought';

  @override
  String get evidenceForHint => 'Facts, not impressions.';

  @override
  String get evidenceAgainst => 'What does not fit this thought';

  @override
  String get evidenceAgainstHint =>
      'Are there other explanations? What would you tell a friend who thought this?';

  @override
  String get balancedThought => 'More accurate thought';

  @override
  String get balancedThoughtHint =>
      'A thought that takes all the facts into account. It does not need to be positive.';

  @override
  String get intensityNow => 'Emotion intensity now';

  @override
  String get sourcesIntro =>
      'Refuge only offers tools studied in work published in peer-reviewed journals. For each one, this page says what the studies show and where they fall short. When a tool rests on a clinical recommendation without a trial, the page says so.';

  @override
  String get notMedicalDevice =>
      'Refuge is not a medical device and does not replace care. Your data stays on this device, in an encrypted database whose key is kept by the system keychain.';

  @override
  String get notMedicalDeviceWeb =>
      'Refuge is not a medical device and does not replace care. In the web version, your data stays in this browser without encryption: use it to try things out, not for your real data.';

  @override
  String get trialNotice =>
      'Trial version. Your data stays in this browser without encryption. Do not use it for your real data.';

  @override
  String get trialGetApp => 'Install the app';

  @override
  String get inTheApp => 'In the app';

  @override
  String get leftOut => 'Left out';

  @override
  String get leftOutIntro =>
      'These approaches are common in wellbeing apps. They are not in Refuge because the evidence is not good enough.';

  @override
  String get helpIntro =>
      'If you are thinking about suicide, or if you or someone else is in danger, call now.';

  @override
  String callNumber(String number) {
    return 'Call $number';
  }

  @override
  String textNumber(String number) {
    return 'Text $number';
  }

  @override
  String get allHelpLines => 'All numbers';

  @override
  String get helpAbroad =>
      'Numbers valid in France. 112 works across the European Union.';

  @override
  String get navCrisis => 'Journal';

  @override
  String get evidenceConsensus => 'Recommended, no trial';

  @override
  String get logCrisis => 'Log a crisis';

  @override
  String get crisisPlan => 'Crisis plan';

  @override
  String get crisisPlanEmpty =>
      'Write it now, while you are calm. During a meltdown or shutdown, you cannot think about what to do.';

  @override
  String get crisisPlanReady =>
      'You can also open it in one tap with the shield at the top of the screen.';

  @override
  String get openPlan => 'Open';

  @override
  String get writePlan => 'Write my plan';

  @override
  String get editPlan => 'Edit';

  @override
  String get crisisIntro =>
      'After a crisis, once you have rested, note what came before it. Over time, recurring triggers become visible and you can act before things overflow, for example by planning breaks, cutting noise or skipping an outing on a tired day.';

  @override
  String get patterns => 'What keeps coming up';

  @override
  String crisisCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: 'once',
    );
    return '$_temp0';
  }

  @override
  String averageLoad(String load, String fatigue) {
    return 'Before a crisis, average sensory load $load/10, average tiredness $fatigue/10.';
  }

  @override
  String get patternsNote =>
      'These leads do not prove any cause, but they are useful to show a professional.';

  @override
  String get noCrisisYet => 'No crisis logged.';

  @override
  String get crisisEntry => 'Crisis';

  @override
  String get deleteCrisisQuestion => 'Delete this crisis?';

  @override
  String get deleteSleepQuestion => 'Delete this night?';

  @override
  String deleteActivityQuestion(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get crisisEntryHint =>
      'Fill this in once you have rested, not during the crisis. Nothing is required: note what you remember.';

  @override
  String get whatKind => 'Type of crisis';

  @override
  String get whatCameBefore => 'What was going on before';

  @override
  String get sensoryLoad => 'Sensory load before the crisis';

  @override
  String get sensoryLoadHigh => 'Completely saturated';

  @override
  String get fatigue => 'Tiredness before the crisis';

  @override
  String get fatigueHigh => 'Exhausted';

  @override
  String get crisisSituationHint => 'Where, when, what you were doing.';

  @override
  String get warningSigns => 'Warning signs';

  @override
  String get warningSignsHint =>
      'What you felt or did just before, for example irritability, urge to escape, sounds too loud, words not coming...';

  @override
  String get crisisHelped => 'What helped';

  @override
  String get crisisHelpedHint => 'What shortened or softened the crisis.';

  @override
  String get madeWorse => 'What made it worse';

  @override
  String get madeWorseHint =>
      'What people said or did, what you tried that did not work.';

  @override
  String get close => 'Close';

  @override
  String get planDoNow => 'What I do now';

  @override
  String get planGoTo => 'Where I go';

  @override
  String get showMessage => 'Show my message';

  @override
  String textContact(String name) {
    return 'Text $name';
  }

  @override
  String get planSigns => 'My signs it is building up';

  @override
  String get planAskOthers => 'What I ask of others';

  @override
  String get planEditIntro =>
      'Write short, in simple words, because you will read this plan when thinking is hard. One action per line. During a crisis, the screen is dark, in large text, with no animation.';

  @override
  String get planDoNowHint =>
      'For example, put on ear defenders, lie down in the dark, use the weighted blanket, don\'t talk.';

  @override
  String get planGoToHint => 'A quiet, dark place where you can be alone.';

  @override
  String get planSignsHint =>
      'To spot them in time and leave before things overflow.';

  @override
  String get planAskOthersHint =>
      'For example, don\'t touch me, don\'t ask me questions, dim the lights, wait until I come back.';

  @override
  String get planMessage => 'Message to show';

  @override
  String get planMessageHint =>
      'Shown in large text to someone with you, for example: \"I am autistic and overloaded. I can\'t talk. Give me 20 quiet minutes, I am OK.\"';

  @override
  String get planContactName => 'Person to tell';

  @override
  String get planContactNameHint => 'Someone who knows what to do.';

  @override
  String get planContactPhone => 'Their number';

  @override
  String get planContactPhoneHint =>
      'The plan offers to text them, so you don\'t have to talk.';

  @override
  String get about => 'About';

  @override
  String get ambientSounds => 'Ambient sounds';

  @override
  String get soundsIntro =>
      'Nature sounds to settle down, or to cover the noise around you with headphones.';

  @override
  String get soundTimer => 'Auto stop';

  @override
  String get noTimer => 'Never';

  @override
  String minutes(int minutes) {
    return '$minutes min';
  }

  @override
  String stopsAt(String time) {
    return 'Stops at $time, fading out.';
  }

  @override
  String get breathingHistory => 'Sessions';

  @override
  String get reminders => 'Reminders';

  @override
  String get backup => 'Backup';

  @override
  String get remindersIntro =>
      'Notifications only show a neutral reminder, with nothing personal in them.';

  @override
  String get activityReminder => 'Today\'s activity';

  @override
  String get activityReminderHint =>
      'A daily reminder to plan or log an activity.';

  @override
  String get checkInReminder => 'Check in again';

  @override
  String get checkInReminderHint =>
      'A reminder two weeks after your last PHQ-9 or GAD-7, then once a week until you take it again.';

  @override
  String reminderTime(String time) {
    return 'Time: $time';
  }

  @override
  String nextReminder(String date) {
    return 'Next reminder on $date';
  }

  @override
  String get notificationsDenied =>
      'Notifications are blocked. Allow them for Refuge in your phone settings.';

  @override
  String get reminderChannel => 'Reminders';

  @override
  String get activityNotification => 'Have you planned an activity today?';

  @override
  String get checkInNotification =>
      'It\'s been two weeks. You can check in again.';

  @override
  String get backupIntro =>
      'Your data stays on this phone. If you uninstall Refuge or change phones, it is lost. A backup copies it to a password-protected file that you keep wherever you like.';

  @override
  String get createBackup => 'Create a backup';

  @override
  String get restoreBackup => 'Restore a backup';

  @override
  String get backupPassword => 'Password';

  @override
  String get backupPasswordConfirm => 'Same password again';

  @override
  String get backupPasswordHint =>
      'At least 8 characters. Without it nobody can read the file, you included.';

  @override
  String get passwordTooShort => 'At least 8 characters';

  @override
  String get passwordMismatch => 'The two passwords don\'t match';

  @override
  String get backupWorking => 'Encrypting, this takes a few seconds.';

  @override
  String get backupSaved => 'Backup saved.';

  @override
  String get restoreWarning =>
      'The data in the file will replace everything currently in Refuge.';

  @override
  String get restore => 'Restore';

  @override
  String get restoreDone => 'Data restored.';

  @override
  String get wrongPassword => 'Wrong password.';

  @override
  String get invalidBackup => 'This file is not a Refuge backup.';

  @override
  String get recoveryTitle => 'Refuge cannot open your data';

  @override
  String get recoveryKeyUnreadable =>
      'The system keychain, which holds the encryption key, is not answering. Your data has not been changed. Try again, and restart the device if it keeps happening.';

  @override
  String get recoveryKeyLost =>
      'The encryption key is no longer in the system keychain. Without it, the data stored here can no longer be read.';

  @override
  String get recoveryUnreadable =>
      'The data file cannot be read. It is damaged, or its encryption key has changed.';

  @override
  String get recoveryOptions =>
      'You can restore a backup file, or start over. Either way, the current file stays on the device, set aside.';

  @override
  String get retry => 'Try again';

  @override
  String get startOver => 'Start over';

  @override
  String get startOverQuestion =>
      'Refuge will start with no data. The current file will be set aside and Refuge will no longer use it.';

  @override
  String get startOverKeyWarning =>
      'If the keychain is still not answering, the encryption key will be erased and the current data can never be read again.';

  @override
  String recoveryDetail(String error) {
    return 'Technical detail: $error';
  }

  @override
  String get calendar => 'Calendar';

  @override
  String get calendarHint =>
      'Mark the days without a crisis too, in one tap. Over a few weeks you see how many crises there really are, and whether things improve.';

  @override
  String get todayQuestion => 'How about today?';

  @override
  String get markGood => 'Okay';

  @override
  String get markHard => 'Hard';

  @override
  String get markCrisis => 'A crisis';

  @override
  String get legendGood => 'Went fine';

  @override
  String get legendHard => 'Hard, no crisis';

  @override
  String get legendCrisis => 'Crises';

  @override
  String get clearDay => 'Clear this day';

  @override
  String get findWords => 'Find the word with the wheel';

  @override
  String get whatYouFelt => 'What you felt';

  @override
  String get wheelPickFamily =>
      'Which family of emotions is closest to what you feel? If unsure, pick one anyway, you can go back.';

  @override
  String get wheelPickWord =>
      'Which word fits best? You can pick several, from several families. The centre keeps the general word.';

  @override
  String get allEmotions => 'All emotions';

  @override
  String get noWordBody => 'No word? Start from the body';

  @override
  String get noWordBodyHint =>
      'Naming an emotion is hard for many autistic people. Noting what the body feels is already useful information.';

  @override
  String get sleep => 'Sleep';

  @override
  String get lastNight => 'Last night';

  @override
  String get logNight => 'Log my night';

  @override
  String get sleepDiary => 'Sleep diary';

  @override
  String get sleepEntryHint =>
      'Fill it in the morning, from memory. Estimates are fine, no need to check the clock during the night.';

  @override
  String nightEndingOn(String date) {
    return 'Night ending on $date';
  }

  @override
  String get bedAndWake => 'Bed and wake times';

  @override
  String get wentToBed => 'Went to bed';

  @override
  String get gotUp => 'Got up';

  @override
  String timeInBed(String duration) {
    return '$duration in bed';
  }

  @override
  String get timeToFallAsleep => 'Time to fall asleep';

  @override
  String get latencyUnder10 => 'Under 10 min';

  @override
  String get latency10to20 => '10 to 20 min';

  @override
  String get latency20to40 => '20 to 40 min';

  @override
  String get latency40to60 => '40 min to 1 h';

  @override
  String get latency60to90 => '1 h to 1 h 30';

  @override
  String get latencyOver90 => 'Over 1 h 30';

  @override
  String get nightAwakenings => 'Awakenings during the night';

  @override
  String get threeOrMore => '3 or more';

  @override
  String get sleepQuality => 'Quality of the night';

  @override
  String get sleepQualityLow => 'Very poor';

  @override
  String get sleepQualityHigh => 'Very good';

  @override
  String nightLine(String bed, String wake, String asleep, int quality) {
    return '$bed to $wake, about $asleep asleep, quality $quality/10';
  }

  @override
  String get sleepIntro =>
      'Logging your nights for two weeks is the first step of cognitive behavioural therapy for insomnia (CBT-I), the first-line treatment for chronic insomnia. The diary shows your real hours, which often differ from how they feel.';

  @override
  String lastTwoWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The last $count nights logged',
      one: 'The last night logged',
    );
    return '$_temp0';
  }

  @override
  String sleepAverages(String inBed, String asleep, String quality) {
    return 'On average $inBed in bed, about $asleep asleep, quality $quality/10.';
  }

  @override
  String slowNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0 taking more than 20 minutes to fall asleep.';
  }

  @override
  String get sleepAndCrises => 'Sleep and crises';

  @override
  String sleepBeforeCrisis(
    String before,
    int beforeCount,
    String other,
    int otherCount,
  ) {
    return 'Average quality of nights before a crisis day $before/10 ($beforeCount nights). Other nights $other/10 ($otherCount nights).';
  }

  @override
  String get sleepTips => 'What CBT for insomnia recommends';

  @override
  String get sleepTipGetUp =>
      'If you are not asleep after about 20 minutes, get up, do something calm in dim light, and go back to bed when you feel sleepy.';

  @override
  String get sleepTipBedForSleep =>
      'Keep the bed for sleep. No screens, work or brooding in bed.';

  @override
  String get sleepTipSameTime =>
      'Get up at the same time every day, weekends included, even after a bad night.';

  @override
  String get sleepTipNaps =>
      'If you nap, keep it short and early in the afternoon.';

  @override
  String get sleepTipRestriction =>
      'Restricting time in bed works very well, but do it with a professional, because it is tiring at first and does not suit everyone.';

  @override
  String get noNightYet => 'No night logged yet.';

  @override
  String get problemSolving => 'Solve a problem';

  @override
  String get solveProblem => 'Start';

  @override
  String get problems => 'Problems';

  @override
  String get thoughtRecords => 'Thought records';

  @override
  String get problemCardHint =>
      'When the problem is real (paperwork, a conflict, a decision) rather than a thought to examine.';

  @override
  String get problemIntro =>
      'Five steps, at your own pace. You can save at any point and come back later.';

  @override
  String get problemStepDefine => 'Define the problem';

  @override
  String get problemField => 'The problem';

  @override
  String get problemFieldHint => 'As concrete as possible. Who, what, when.';

  @override
  String get goalField => 'What you want to achieve';

  @override
  String get goalFieldHint =>
      'A result you will be able to check, for example \"called the benefits office before Friday\".';

  @override
  String get problemStepOptions => 'All possible solutions';

  @override
  String get problemStepOptionsHint =>
      'Write everything that comes, even what seems impossible or odd. Sorting comes later.';

  @override
  String optionN(int n) {
    return 'Solution $n';
  }

  @override
  String get addOption => 'Add a solution';

  @override
  String get problemStepWeigh => 'Weigh and choose';

  @override
  String get problemStepWeighHint =>
      'For each solution, the pros and cons, then pick the one that seems most doable. It does not need to be perfect.';

  @override
  String get pros => 'Pros';

  @override
  String get cons => 'Cons';

  @override
  String get chosenOption => 'Chosen solution';

  @override
  String get problemStepPlan => 'The plan';

  @override
  String get planField => 'What you will do';

  @override
  String get planFieldHint =>
      'The first small step, and when. For example \"Tuesday 10 am, write the email\".';

  @override
  String get problemStepReview => 'Review';

  @override
  String get problemStepReviewHint =>
      'After trying. If it did not work, go back to step 3 and pick another solution.';

  @override
  String get outcomeField => 'How it went';

  @override
  String get solvedField => 'Is the problem solved?';

  @override
  String get solvedLow => 'Not at all';

  @override
  String get solvedHigh => 'Completely';

  @override
  String solvedScore(int score) {
    return 'solved $score/10';
  }

  @override
  String get deleteProblemQuestion => 'Delete this problem?';

  @override
  String get reportTitle => 'Summary for a professional';

  @override
  String get reportIntro =>
      'A PDF to show or send to your doctor, psychologist or psychiatrist. It covers questionnaires, crises, the calendar, sleep and activities over the chosen period. Thought records, problems and self-compassion notes are left out.';

  @override
  String get reportPeriodTitle => 'Period';

  @override
  String lastMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last $count months',
      one: 'Last month',
    );
    return '$_temp0';
  }

  @override
  String get reportIncludeNotes => 'Include written crisis notes';

  @override
  String get reportIncludeNotesHint =>
      'The situation, signs, what helped and what made it worse. Otherwise only the ticked choices appear.';

  @override
  String get reportPrivacy =>
      'The PDF is not encrypted. Only send it to someone you trust.';

  @override
  String get reportShare => 'Share the PDF';

  @override
  String get reportSave => 'Save the PDF';

  @override
  String reportPeriod(String from, String to) {
    return 'From $from to $to';
  }

  @override
  String get reportDisclaimer =>
      'Personal notes kept with the Refuge app. They are not clinical data. The questionnaires are screening tools and do not diagnose.';

  @override
  String get reportQuestionnaires => 'Questionnaires';

  @override
  String get reportNothing => 'Nothing logged in this period.';

  @override
  String get reportDate => 'Date';

  @override
  String get reportQuestionnaire => 'Questionnaire';

  @override
  String get reportScore => 'Score';

  @override
  String get reportAboveThreshold => 'above the cut-off';

  @override
  String get reportBelowThreshold => 'below the cut-off';

  @override
  String reportPhq9Item9(String dates) {
    return 'PHQ-9, item 9 (thoughts of death or self-harm): non-zero answer on $dates.';
  }

  @override
  String get reportCrisesAndDays => 'Crises and calendar';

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
      one: '1 crisis',
      zero: 'No crisis',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
      zero: 'no day',
    );
    return '$_temp0 (meltdown $meltdowns, shutdown $shutdowns) over $_temp1. Days logged without a crisis: $good fine, $hard hard.';
  }

  @override
  String get reportMonth => 'Month';

  @override
  String get reportTopTriggers => 'Most frequent triggers';

  @override
  String get reportTopFeelings => 'Most frequent emotions and sensations';

  @override
  String get reportCrisisList => 'List of crises';

  @override
  String get reportKind => 'Type';

  @override
  String get reportLoadFatigue => 'Load / tiredness (0-10)';

  @override
  String get reportCrisisNotes => 'Crisis notes';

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
      other: '$nights nights logged',
      one: '1 night logged',
    );
    return '$_temp0. Average bedtime $bed, average wake time $wake, $inBed in bed, about $asleep asleep, average quality $quality/10.';
  }

  @override
  String reportSleepDifficulties(int slow, int woken) {
    String _temp0 = intl.Intl.pluralLogic(
      slow,
      locale: localeName,
      other: '$slow nights',
      one: '1 night',
      zero: 'no night',
    );
    String _temp1 = intl.Intl.pluralLogic(
      woken,
      locale: localeName,
      other: '$woken nights',
      one: '1 night',
      zero: 'no night',
    );
    return 'More than 20 minutes to fall asleep: $_temp0. Two or more awakenings: $_temp1.';
  }

  @override
  String reportActivities(int done, int planned) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done activities done',
      one: '1 activity done',
      zero: 'No activity done',
    );
    return '$_temp0 out of $planned planned.';
  }

  @override
  String get reportFooter =>
      'Document created by the user with Refuge, a self-help app that is not a medical device.';

  @override
  String get reportLevel => 'Level';

  @override
  String get reportTriggers => 'Triggers';

  @override
  String get reportFeelings => 'Emotions and sensations';

  @override
  String muscleGroupOf(int number, int count) {
    return 'Group $number of $count';
  }

  @override
  String get tenseNow => 'Tense';

  @override
  String get releaseNow => 'Release';

  @override
  String get releaseHint =>
      'Let go all at once. Notice the difference between tension and relaxation.';

  @override
  String get edit => 'Edit';

  @override
  String get exposure => 'Graded exposure';

  @override
  String get exposureCardHint =>
      'When a fear makes you avoid situations. You face them bit by bit, from the easiest to the hardest.';

  @override
  String get newLadder => 'New ladder';

  @override
  String get exposureLadders => 'Exposure ladders';

  @override
  String get exposureLadder => 'Exposure ladder';

  @override
  String stepCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
      zero: 'no step',
    );
    return '$_temp0';
  }

  @override
  String get exposureIntro =>
      'List situations you avoid because of this fear, from the easiest to the hardest. For each one, rate the fear you expect to feel, from 0 to 10. Include at least one easy step, around 3 out of 10, to start with.';

  @override
  String get exposureWarning =>
      'Exposure is for a fear that is too strong for the real danger. It is not for getting used to sensory overload, or for hiding your autism. If a step brings you close to a meltdown or a shutdown, stop and pick an easier step. For a very intense fear, or one linked to trauma, get help from a professional.';

  @override
  String get ladderFear => 'What I fear or avoid';

  @override
  String get ladderFearHint => 'For example: phoning strangers.';

  @override
  String get ladderGoal => 'What I would like to be able to do';

  @override
  String get ladderGoalHint => 'For example: call the doctor\'s office myself.';

  @override
  String ladderGoalShown(String goal) {
    return 'Goal: $goal';
  }

  @override
  String get ladderSteps => 'Steps';

  @override
  String get ladderStepsHint =>
      'They will be sorted from the easiest to the hardest.';

  @override
  String stepN(int number) {
    return 'Step $number';
  }

  @override
  String get expectedFear => 'Expected fear';

  @override
  String expectedFearShown(int fear) {
    return 'Expected fear: $fear/10';
  }

  @override
  String get fearNone => 'No fear';

  @override
  String get fearWorst => 'Worst possible';

  @override
  String get addStep => 'Add a step';

  @override
  String get removeStep => 'Remove step';

  @override
  String get deleteLadderQuestion => 'Delete this ladder and all its attempts?';

  @override
  String get exposureHowTo =>
      'Start with the easiest step. Before, write down what you fear will happen. Stay in the situation without escaping and without your safety habits (holding your phone, leaving before the end, bringing someone along...), long enough to check whether your fear comes true. Afterwards, write down what really happened. Repeat the same step several times, and move on to the next one when it feels doable.';

  @override
  String get noStepYet => 'No step. Edit the ladder to add some.';

  @override
  String attemptCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attempts',
      one: '1 attempt',
      zero: 'not tried yet',
    );
    return '$_temp0';
  }

  @override
  String lastPeakFear(int fear) {
    return 'peak fear last time: $fear/10';
  }

  @override
  String get exposureStep => 'Step';

  @override
  String get newAttempt => 'Log an attempt';

  @override
  String get attempts => 'Attempts';

  @override
  String get noAttemptYet => 'No attempt yet.';

  @override
  String fearBeforeShort(int fear) {
    return 'before: $fear/10';
  }

  @override
  String fearPeakShort(int fear) {
    return 'peak: $fear/10';
  }

  @override
  String fearAfterShort(int fear) {
    return 'end: $fear/10';
  }

  @override
  String get attempt => 'Attempt';

  @override
  String get attemptBefore => 'Before';

  @override
  String get attemptExpectation => 'What I fear will happen';

  @override
  String get attemptExpectationHint =>
      'Be specific: what would happen, and how sure are you?';

  @override
  String get fearBefore => 'Fear before starting';

  @override
  String get attemptAfter => 'After';

  @override
  String get fearPeak => 'Strongest fear during the attempt';

  @override
  String get fearAfter => 'Fear at the end';

  @override
  String get attemptOutcome => 'What happened';

  @override
  String get attemptOutcomeHint =>
      'Did what you feared happen? What do you take from it?';

  @override
  String get deleteAttemptQuestion => 'Delete this attempt?';

  @override
  String get selfCompassion => 'Self-compassion';

  @override
  String get compassionCardHint =>
      'After a crisis or a moment you blame yourself for. You write to yourself as you would write to a friend.';

  @override
  String get compassionWrite => 'Write';

  @override
  String get compassionNotes => 'Self-compassion notes';

  @override
  String get compassionIntro =>
      'We sometimes talk to ourselves more harshly than we would to a friend. This exercise has you write to yourself as you would write to them. Nothing is required, and you can save at any time and come back later.';

  @override
  String get compassionWarningTitle => 'Before you start';

  @override
  String get compassionWarning =>
      'This exercise can bring up painful emotions or memories. It happened to more than half of the autistic adults who followed a self-compassion programme, and for many the discomfort faded with practice. If it is too much, stop. You can come back another day, or not at all. If you are in a very bad place right now or are thinking about suicide, do not do it alone. Do it with a professional or someone you trust.';

  @override
  String get compassionStepEvent => 'What happened';

  @override
  String compassionAfterCrisis(String date) {
    return 'After the crisis on $date';
  }

  @override
  String get compassionEvent => 'The facts';

  @override
  String get compassionEventHint =>
      'Without judging yourself, as a camera would have filmed them.';

  @override
  String get blameNow => 'How much you blame yourself';

  @override
  String get blameLow => 'Not at all';

  @override
  String get blameHigh => 'A great deal';

  @override
  String get compassionStepSelfTalk => 'What you tell yourself';

  @override
  String get compassionSelfTalk => 'What I have been telling myself';

  @override
  String get compassionSelfTalkHint =>
      'Word for word if you can, for example \"I ruined everything\" or \"I am useless\".';

  @override
  String get compassionStepFriend => 'If it had happened to a friend';

  @override
  String get compassionStepFriendHint =>
      'Imagine someone you like went through exactly the same thing. If that is hard to picture, think of what someone who cares about you would say to you.';

  @override
  String get compassionToFriend => 'What I would tell them';

  @override
  String get compassionToFriendHint =>
      'For example \"You were exhausted and it was too loud. You held on as long as you could.\"';

  @override
  String get compassionNotAlone =>
      'In studies, other autistic adults also describe an overload, then a loss of control or a complete stop. You are not the only one going through this.';

  @override
  String get compassionStepSelf => 'What you can tell yourself';

  @override
  String get compassionStepSelfHint =>
      'Take what you would tell that friend and write it for yourself. Accurate words are enough, no need for compliments.';

  @override
  String get compassionToSelf => 'What I tell myself now';

  @override
  String get compassionToSelfHint =>
      'For example \"I was exhausted and it was too loud. I held on as long as I could.\"';

  @override
  String get blameAfter => 'How much you blame yourself now';

  @override
  String get compassionBackdraft =>
      'It is stronger than at the start. That happens with this exercise, and it is not a failure. Leave it for today. The Soothe tab has ways to come back down.';

  @override
  String get deleteCompassionQuestion => 'Delete this note?';

  @override
  String get afterCrisisTitle => 'After the crisis';

  @override
  String get afterCrisisBody =>
      'If you have been blaming yourself since your last crisis, a short exercise has you write to yourself as you would write to a friend. It can stir things up. Do it once you are rested, or not at all. The note will be kept in the Thoughts tab.';

  @override
  String get afterCrisisTry => 'Try it';

  @override
  String get notThisTime => 'Not this time';

  @override
  String get imaginedPlace => 'Imagined safe place';

  @override
  String get imaginedPlaceEmpty =>
      'A place, real or made up, where you feel safe, described through your senses. Prepare it while calm and go there a few times before you need it, so that it comes back more easily during a crisis.';

  @override
  String get imaginedPlaceReady =>
      'Go there now and then when you are well. It also opens from your crisis plan.';

  @override
  String get goThere => 'Go there';

  @override
  String get describePlace => 'Describe it';

  @override
  String get editPlace => 'Edit';

  @override
  String get goToImaginedPlace => 'Go to my safe place';

  @override
  String get placeEditIntro =>
      'Pick a calm place, real or made up: a room, a beach, a forest, a place that does not exist. Describe what you notice there with each sense, in short sentences. About 4% of people do not see pictures in their mind. If that is you, go through sounds, touch, or what you know about the place. Any field can stay empty.';

  @override
  String get placeWarningTitle => 'Before you start';

  @override
  String get placeWarning =>
      'Pick a place that is not tied to any painful memory, preferably with nobody else in it. In people who have been through trauma, the place can turn and bring memories back. If that happens, open your eyes and stop. The Soothe tab has ways to come back down. For trauma, see a trained professional.';

  @override
  String get placeName => 'Its name';

  @override
  String get placeNameHint =>
      'A word to find it again, for example \"the cabin\".';

  @override
  String get placeSight => 'What I see';

  @override
  String get placeSightHint => 'The colours, the light, the shapes around me.';

  @override
  String get placeSound => 'What I hear';

  @override
  String get placeSoundHint =>
      'For example rain on the roof, the wind, or silence.';

  @override
  String get placeTouch => 'What I feel on my skin';

  @override
  String get placeTouchHint =>
      'The temperature, the ground under my feet, a blanket, the air.';

  @override
  String get placeSmell => 'The smells';

  @override
  String get placeSmellHint => 'For example wood, grass, bread.';

  @override
  String get placeGoThere =>
      'You are going to your safe place. Read each step, then close your eyes if you like and stay there a moment before moving on.';

  @override
  String placeGoTo(String name) {
    return 'You are going to your place: $name. Read each step, then close your eyes if you like and stay there a moment before moving on.';
  }

  @override
  String get placeYouSee => 'What you see';

  @override
  String get placeYouHear => 'What you hear';

  @override
  String get placeYouFeel => 'On your skin';

  @override
  String get placeYouSmell => 'The smells';

  @override
  String get placeStay =>
      'Stay there as long as you like. If the place turns unpleasant, open your eyes and come back here.';

  @override
  String get placeNext => 'Next';

  @override
  String get placeDone => 'Done';

  @override
  String get selfMessages => 'Messages to myself';

  @override
  String get mySelfMessages => 'My messages';

  @override
  String get selfMessagesIntro =>
      'During a crisis, the same thoughts go round and round and you lose perspective. On a calm day, write, record or film what you will need to hear then. During the crisis they open from the plan, one at a time, in the order of this list.';

  @override
  String get selfMessagesIdeas =>
      'A few ideas: \"What I perceived is not necessarily what happened.\" \"I don\'t have to sort anything out now.\" \"It always passes, even if I can\'t believe it right now.\" \"I\'ll look at it again tomorrow, once I\'m rested.\"';

  @override
  String get selfMessagesLoopTitle => 'Once, not on a loop';

  @override
  String get selfMessagesLoop =>
      'Read or listen to your messages once, then move on to what your plan says. Replaying them again and again for reassurance keeps anxiety going instead of calming it. If you catch yourself doing it, close the screen and do something else.';

  @override
  String get noSelfMessage => 'No message yet.';

  @override
  String get reorderHint => 'Drag a message to change the order.';

  @override
  String get addTextMessage => 'Write';

  @override
  String get addAudioMessage => 'Record my voice';

  @override
  String get addVideoMessage => 'Film myself';

  @override
  String get textMessage => 'Written message';

  @override
  String get audioMessage => 'Audio message';

  @override
  String get videoMessage => 'Video message';

  @override
  String get selfMessageBody => 'Message';

  @override
  String get selfMessageBodyHint =>
      'Short, in simple words, as if you were talking to yourself at the worst moment.';

  @override
  String get selfMessageTitle => 'Title';

  @override
  String get selfMessageTitleHint =>
      'Optional. Shown under the recording during the crisis.';

  @override
  String get deleteSelfMessageQuestion => 'Delete this message?';

  @override
  String get stopRecording => 'Stop';

  @override
  String get recordAgain => 'Record again';

  @override
  String get filmAgain => 'Film again';

  @override
  String get switchCamera => 'Switch camera';

  @override
  String recordLimit(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes at most.',
      one: '1 minute at most.',
    );
    return '$_temp0';
  }

  @override
  String get microphoneDenied =>
      'Refuge has no access to the microphone. Allow it in the settings.';

  @override
  String get cameraDenied =>
      'Refuge has no access to the camera or the microphone. Allow them in the settings.';

  @override
  String get noCamera => 'No camera found.';

  @override
  String recordingFailed(String error) {
    return 'The recording failed: $error';
  }

  @override
  String get videoUnavailable =>
      'Videos play on the phone or in the web version, not on this computer.';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get nextMessage => 'Next message';

  @override
  String get previousMessage => 'Previous';

  @override
  String messagePosition(int index, int count) {
    return '$index of $count';
  }

  @override
  String get film => 'Film';

  @override
  String get howItWorks => 'How it works';

  @override
  String get moreInfo => 'More information';

  @override
  String seeAll(int count) {
    return 'See all ($count)';
  }

  @override
  String get seeLess => 'See less';
}
