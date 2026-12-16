import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:refuge/core/dates.dart';

export 'package:refuge/core/dates.dart' show dayKey;

abstract interface class Entry {
  String get id;
  Map<String, Object?> toJson();
}

final _random = Random();

String newId() =>
    '${DateTime.now().microsecondsSinceEpoch}-${_random.nextInt(0xFFFFFFFF)}';

DateTime _date(Object? value) => DateTime.parse(value as String);

DateTime? _optionalDate(Object? value) =>
    value == null ? null : DateTime.parse(value as String);

class BreathingSession implements Entry {
  const BreathingSession({
    required this.id,
    required this.at,
    required this.protocol,
    required this.seconds,
    this.stressBefore,
    this.stressAfter,
  });

  factory BreathingSession.fromJson(Map<String, Object?> json) =>
      BreathingSession(
        id: json['id'] as String,
        at: _date(json['at']),
        protocol: json['protocol'] as String,
        seconds: json['seconds'] as int,
        stressBefore: json['stressBefore'] as int?,
        stressAfter: json['stressAfter'] as int?,
      );

  @override
  final String id;
  final DateTime at;
  final String protocol;
  final int seconds;
  final int? stressBefore;
  final int? stressAfter;

  int? get change => stressBefore == null || stressAfter == null
      ? null
      : stressAfter! - stressBefore!;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'protocol': protocol,
    'seconds': seconds,
    'stressBefore': stressBefore,
    'stressAfter': stressAfter,
  };
}

class QuestionnaireResult implements Entry {
  const QuestionnaireResult({
    required this.id,
    required this.at,
    required this.questionnaire,
    required this.answers,
  });

  factory QuestionnaireResult.fromJson(Map<String, Object?> json) =>
      QuestionnaireResult(
        id: json['id'] as String,
        at: _date(json['at']),
        questionnaire: json['questionnaire'] as String,
        answers: (json['answers'] as List).cast<int>(),
      );

  @override
  final String id;
  final DateTime at;
  final String questionnaire;
  final List<int> answers;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'questionnaire': questionnaire,
    'answers': answers,
  };
}

class Activity implements Entry {
  const Activity({
    required this.id,
    required this.title,
    required this.plannedFor,
    this.doneAt,
    this.pleasure,
    this.mastery,
  });

  factory Activity.fromJson(Map<String, Object?> json) => Activity(
    id: json['id'] as String,
    title: json['title'] as String,
    plannedFor: _date(json['plannedFor']),
    doneAt: _optionalDate(json['doneAt']),
    pleasure: json['pleasure'] as int?,
    mastery: json['mastery'] as int?,
  );

  @override
  final String id;
  final String title;
  final DateTime plannedFor;
  final DateTime? doneAt;
  final int? pleasure;
  final int? mastery;

  bool get done => doneAt != null;

  Activity replan({required String title, required DateTime plannedFor}) =>
      Activity(
        id: id,
        title: title,
        plannedFor: plannedFor,
        doneAt: doneAt,
        pleasure: pleasure,
        mastery: mastery,
      );

  Activity complete({required DateTime at, int? pleasure, int? mastery}) =>
      Activity(
        id: id,
        title: title,
        plannedFor: plannedFor,
        doneAt: at,
        pleasure: pleasure,
        mastery: mastery,
      );

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'plannedFor': plannedFor.toIso8601String(),
    'doneAt': doneAt?.toIso8601String(),
    'pleasure': pleasure,
    'mastery': mastery,
  };
}

class ThoughtRecord implements Entry {
  const ThoughtRecord({
    required this.id,
    required this.at,
    required this.situation,
    required this.emotion,
    this.intensityBefore,
    required this.automaticThought,
    required this.evidenceFor,
    required this.evidenceAgainst,
    required this.balancedThought,
    required this.intensityAfter,
  });

  factory ThoughtRecord.fromJson(Map<String, Object?> json) => ThoughtRecord(
    id: json['id'] as String,
    at: _date(json['at']),
    situation: json['situation'] as String,
    emotion: json['emotion'] as String,
    intensityBefore: json['intensityBefore'] as int?,
    automaticThought: json['automaticThought'] as String,
    evidenceFor: json['evidenceFor'] as String,
    evidenceAgainst: json['evidenceAgainst'] as String,
    balancedThought: json['balancedThought'] as String,
    intensityAfter: json['intensityAfter'] as int?,
  );

  @override
  final String id;
  final DateTime at;
  final String situation;
  final String emotion;
  final int? intensityBefore;
  final String automaticThought;
  final String evidenceFor;
  final String evidenceAgainst;
  final String balancedThought;
  final int? intensityAfter;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'situation': situation,
    'emotion': emotion,
    'intensityBefore': intensityBefore,
    'automaticThought': automaticThought,
    'evidenceFor': evidenceFor,
    'evidenceAgainst': evidenceAgainst,
    'balancedThought': balancedThought,
    'intensityAfter': intensityAfter,
  };
}

enum CrisisKind { meltdown, shutdown, unsure }

enum DayMood { good, hard }

class CrisisEntry implements Entry {
  const CrisisEntry({
    required this.id,
    required this.at,
    required this.kind,
    required this.triggers,
    this.sensoryLoad,
    this.fatigue,
    required this.situation,
    required this.warningSigns,
    required this.helped,
    required this.madeWorse,
    this.emotions = const [],
    this.bodySignals = const [],
  });

  factory CrisisEntry.fromJson(Map<String, Object?> json) => CrisisEntry(
    id: json['id'] as String,
    at: _date(json['at']),
    kind: CrisisKind.values.byName(json['kind'] as String),
    triggers: (json['triggers'] as List).cast<String>(),
    sensoryLoad: json['sensoryLoad'] as int?,
    fatigue: json['fatigue'] as int?,
    situation: json['situation'] as String,
    warningSigns: json['warningSigns'] as String,
    helped: json['helped'] as String,
    madeWorse: json['madeWorse'] as String,
    emotions: (json['emotions'] as List?)?.cast<String>() ?? const [],
    bodySignals: (json['bodySignals'] as List?)?.cast<String>() ?? const [],
  );

  @override
  final String id;
  final DateTime at;
  final CrisisKind kind;
  final List<String> triggers;
  final int? sensoryLoad;
  final int? fatigue;
  final String situation;
  final String warningSigns;
  final String helped;
  final String madeWorse;
  final List<String> emotions;
  final List<String> bodySignals;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'kind': kind.name,
    'triggers': triggers,
    'sensoryLoad': sensoryLoad,
    'fatigue': fatigue,
    'situation': situation,
    'warningSigns': warningSigns,
    'helped': helped,
    'madeWorse': madeWorse,
    'emotions': emotions,
    'bodySignals': bodySignals,
  };
}

enum BreathingView { circle, wave }

class BreathingPreferences {
  const BreathingPreferences({
    this.view = BreathingView.circle,
    this.vibrate = true,
    this.voice = false,
  });

  factory BreathingPreferences.fromJson(Map<String, Object?> json) =>
      BreathingPreferences(
        view:
            BreathingView.values.asNameMap()[json['view']] ??
            BreathingView.circle,
        vibrate: json['vibrate'] != false,
        voice: json['voice'] == true,
      );

  final BreathingView view;

  /// Applies to every guided exercise, muscle relaxation included.
  final bool vibrate;

  /// Off until asked for, so that the phone does not start talking out loud
  /// in a public place.
  final bool voice;

  BreathingPreferences copyWith({
    BreathingView? view,
    bool? vibrate,
    bool? voice,
  }) => BreathingPreferences(
    view: view ?? this.view,
    vibrate: vibrate ?? this.vibrate,
    voice: voice ?? this.voice,
  );

  Map<String, Object?> toJson() => {
    'view': view.name,
    'vibrate': vibrate,
    'voice': voice,
  };
}

enum SelfMessageKind { text, audio, video }

/// Something said to oneself on a calm day, to read or hear during a crisis.
/// A recording is kept apart, in a [MediaFile] with the same id, so that the
/// list loads without it.
class SelfMessage implements Entry {
  const SelfMessage({
    required this.id,
    required this.position,
    required this.kind,
    required this.body,
    this.seconds,
  });

  factory SelfMessage.fromJson(Map<String, Object?> json) => SelfMessage(
    id: json['id'] as String,
    position: json['position'] as int,
    kind: SelfMessageKind.values.byName(json['kind'] as String),
    body: json['body'] as String,
    seconds: json['seconds'] as int?,
  );

  @override
  final String id;
  final int position;
  final SelfMessageKind kind;

  /// The message itself, or the title of a recording.
  final String body;
  final int? seconds;

  SelfMessage movedTo(int position) => SelfMessage(
    id: id,
    position: position,
    kind: kind,
    body: body,
    seconds: seconds,
  );

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'position': position,
    'kind': kind.name,
    'body': body,
    'seconds': seconds,
  };
}

class MediaFile implements Entry {
  const MediaFile({required this.id, required this.mime, required this.bytes});

  factory MediaFile.fromJson(Map<String, Object?> json) => MediaFile(
    id: json['id'] as String,
    mime: json['mime'] as String,
    bytes: base64Decode(json['bytes'] as String),
  );

  @override
  final String id;
  final String mime;
  final Uint8List bytes;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'mime': mime,
    'bytes': base64Encode(bytes),
  };
}

class CrisisPlan {
  const CrisisPlan({
    this.warningSigns = '',
    this.whatHelps = '',
    this.askOthers = '',
    this.safePlace = '',
    this.contactName = '',
    this.contactPhone = '',
    this.messageForOthers = '',
  });

  factory CrisisPlan.fromJson(Map<String, Object?> json) => CrisisPlan(
    warningSigns: json['warningSigns'] as String? ?? '',
    whatHelps: json['whatHelps'] as String? ?? '',
    askOthers: json['askOthers'] as String? ?? '',
    safePlace: json['safePlace'] as String? ?? '',
    contactName: json['contactName'] as String? ?? '',
    contactPhone: json['contactPhone'] as String? ?? '',
    messageForOthers: json['messageForOthers'] as String? ?? '',
  );

  final String warningSigns;
  final String whatHelps;
  final String askOthers;
  final String safePlace;
  final String contactName;
  final String contactPhone;
  final String messageForOthers;

  bool get isEmpty => [
    warningSigns,
    whatHelps,
    askOthers,
    safePlace,
    contactName,
    contactPhone,
    messageForOthers,
  ].every((v) => v.isEmpty);

  Map<String, Object?> toJson() => {
    'warningSigns': warningSigns,
    'whatHelps': whatHelps,
    'askOthers': askOthers,
    'safePlace': safePlace,
    'contactName': contactName,
    'contactPhone': contactPhone,
    'messageForOthers': messageForOthers,
  };
}

/// A place described through each sense, built while calm and recalled in a
/// crisis.
class ImaginedPlace {
  const ImaginedPlace({
    this.name = '',
    this.sight = '',
    this.sound = '',
    this.touch = '',
    this.smell = '',
  });

  factory ImaginedPlace.fromJson(Map<String, Object?> json) => ImaginedPlace(
    name: json['name'] as String? ?? '',
    sight: json['sight'] as String? ?? '',
    sound: json['sound'] as String? ?? '',
    touch: json['touch'] as String? ?? '',
    smell: json['smell'] as String? ?? '',
  );

  final String name;
  final String sight;
  final String sound;
  final String touch;
  final String smell;

  bool get isEmpty => [sight, sound, touch, smell].every((v) => v.isEmpty);

  Map<String, Object?> toJson() => {
    'name': name,
    'sight': sight,
    'sound': sound,
    'touch': touch,
    'smell': smell,
  };
}

/// A day marked without a crisis. Crisis days come from [CrisisEntry].
class DayCheck implements Entry {
  const DayCheck({required this.day, required this.mood});

  factory DayCheck.fromJson(Map<String, Object?> json) => DayCheck(
    day: _date(json['day']),
    mood: DayMood.values.byName(json['mood'] as String),
  );

  DayCheck.fromRow({required String id, required this.mood})
    : day = DateTime.parse(id);

  final DateTime day;
  final DayMood mood;

  @override
  String get id => dayKey(day);

  @override
  Map<String, Object?> toJson() => {'day': id, 'mood': mood.name};
}

class SleepEntry implements Entry {
  const SleepEntry({
    required this.night,
    required this.bedTime,
    required this.wakeTime,
    required this.latency,
    required this.awakenings,
    required this.quality,
  });

  factory SleepEntry.fromJson(Map<String, Object?> json) => SleepEntry(
    night: _date(json['night']),
    bedTime: json['bedTime'] as int,
    wakeTime: json['wakeTime'] as int,
    latency: json['latency'] as int,
    awakenings: json['awakenings'] as int,
    quality: json['quality'] as int,
  );

  SleepEntry.fromRow({
    required String id,
    required this.bedTime,
    required this.wakeTime,
    required this.latency,
    required this.awakenings,
    required this.quality,
  }) : night = DateTime.parse(id);

  /// The morning the night ended.
  final DateTime night;

  /// Minutes since midnight, like [wakeTime].
  final int bedTime;
  final int wakeTime;
  final int latency;
  final int awakenings;
  final int quality;

  int get minutesInBed => (wakeTime - bedTime) % (24 * 60);

  int get minutesAsleep => (minutesInBed - latency).clamp(0, minutesInBed);

  @override
  String get id => dayKey(night);

  @override
  Map<String, Object?> toJson() => {
    'night': id,
    'bedTime': bedTime,
    'wakeTime': wakeTime,
    'latency': latency,
    'awakenings': awakenings,
    'quality': quality,
  };
}

class ProblemOption {
  const ProblemOption({this.text = '', this.pros = '', this.cons = ''});

  factory ProblemOption.fromJson(Map<String, Object?> json) => ProblemOption(
    text: json['text'] as String? ?? '',
    pros: json['pros'] as String? ?? '',
    cons: json['cons'] as String? ?? '',
  );

  final String text;
  final String pros;
  final String cons;

  Map<String, Object?> toJson() => {'text': text, 'pros': pros, 'cons': cons};
}

class ProblemRecord implements Entry {
  const ProblemRecord({
    required this.id,
    required this.at,
    required this.problem,
    this.goal = '',
    this.options = const [],
    this.chosen,
    this.plan = '',
    this.outcome = '',
    this.solved,
  });

  factory ProblemRecord.fromJson(Map<String, Object?> json) => ProblemRecord(
    id: json['id'] as String,
    at: _date(json['at']),
    problem: json['problem'] as String,
    goal: json['goal'] as String? ?? '',
    options: [
      for (final o in json['options'] as List? ?? const [])
        ProblemOption.fromJson((o as Map).cast<String, Object?>()),
    ],
    chosen: json['chosen'] as int?,
    plan: json['plan'] as String? ?? '',
    outcome: json['outcome'] as String? ?? '',
    solved: json['solved'] as int?,
  );

  @override
  final String id;
  final DateTime at;
  final String problem;
  final String goal;
  final List<ProblemOption> options;
  final int? chosen;
  final String plan;
  final String outcome;
  final int? solved;

  ProblemOption? get chosenOption =>
      chosen == null || chosen! >= options.length ? null : options[chosen!];

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'problem': problem,
    'goal': goal,
    'options': [for (final o in options) o.toJson()],
    'chosen': chosen,
    'plan': plan,
    'outcome': outcome,
    'solved': solved,
  };
}

class ExposureStep {
  const ExposureStep({required this.id, this.text = '', this.fear});

  factory ExposureStep.fromJson(Map<String, Object?> json) => ExposureStep(
    id: json['id'] as String,
    text: json['text'] as String? ?? '',
    fear: json['fear'] as int?,
  );

  final String id;
  final String text;
  final int? fear;

  Map<String, Object?> toJson() => {'id': id, 'text': text, 'fear': fear};
}

class ExposureLadder implements Entry {
  const ExposureLadder({
    required this.id,
    required this.at,
    required this.fear,
    this.goal = '',
    this.steps = const [],
  });

  factory ExposureLadder.fromJson(Map<String, Object?> json) => ExposureLadder(
    id: json['id'] as String,
    at: _date(json['at']),
    fear: json['fear'] as String,
    goal: json['goal'] as String? ?? '',
    steps: [
      for (final s in json['steps'] as List? ?? const [])
        ExposureStep.fromJson((s as Map).cast<String, Object?>()),
    ],
  );

  @override
  final String id;
  final DateTime at;
  final String fear;
  final String goal;
  final List<ExposureStep> steps;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'fear': fear,
    'goal': goal,
    'steps': [for (final s in steps) s.toJson()],
  };
}

class ExposureAttempt implements Entry {
  const ExposureAttempt({
    required this.id,
    required this.ladder,
    required this.step,
    required this.at,
    this.expectation = '',
    this.fearBefore,
    this.fearPeak,
    this.fearAfter,
    this.outcome = '',
  });

  factory ExposureAttempt.fromJson(Map<String, Object?> json) =>
      ExposureAttempt(
        id: json['id'] as String,
        ladder: json['ladder'] as String,
        step: json['step'] as String,
        at: _date(json['at']),
        expectation: json['expectation'] as String? ?? '',
        fearBefore: json['fearBefore'] as int?,
        fearPeak: json['fearPeak'] as int?,
        fearAfter: json['fearAfter'] as int?,
        outcome: json['outcome'] as String? ?? '',
      );

  @override
  final String id;
  final String ladder;
  final String step;
  final DateTime at;
  final String expectation;
  final int? fearBefore;
  final int? fearPeak;
  final int? fearAfter;
  final String outcome;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'ladder': ladder,
    'step': step,
    'at': at.toIso8601String(),
    'expectation': expectation,
    'fearBefore': fearBefore,
    'fearPeak': fearPeak,
    'fearAfter': fearAfter,
    'outcome': outcome,
  };
}

class CompassionNote implements Entry {
  const CompassionNote({
    required this.id,
    required this.at,
    this.crisis,
    this.event = '',
    this.selfTalk = '',
    this.toFriend = '',
    this.toSelf = '',
    this.blameBefore,
    this.blameAfter,
  });

  factory CompassionNote.fromJson(Map<String, Object?> json) => CompassionNote(
    id: json['id'] as String,
    at: _date(json['at']),
    crisis: json['crisis'] as String?,
    event: json['event'] as String? ?? '',
    selfTalk: json['selfTalk'] as String? ?? '',
    toFriend: json['toFriend'] as String? ?? '',
    toSelf: json['toSelf'] as String? ?? '',
    blameBefore: json['blameBefore'] as int?,
    blameAfter: json['blameAfter'] as int?,
  );

  @override
  final String id;
  final DateTime at;

  /// The id of the [CrisisEntry] this note follows, if any.
  final String? crisis;
  final String event;
  final String selfTalk;
  final String toFriend;
  final String toSelf;
  final int? blameBefore;
  final int? blameAfter;

  @override
  Map<String, Object?> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'crisis': crisis,
    'event': event,
    'selfTalk': selfTalk,
    'toFriend': toFriend,
    'toSelf': toSelf,
    'blameBefore': blameBefore,
    'blameAfter': blameAfter,
  };
}

class CompassionOffer {
  const CompassionOffer({this.declinedUpTo});

  factory CompassionOffer.fromJson(Map<String, Object?> json) =>
      CompassionOffer(declinedUpTo: _optionalDate(json['declinedUpTo']));

  /// The exercise is no longer offered for crises up to this moment.
  final DateTime? declinedUpTo;

  Map<String, Object?> toJson() => {
    'declinedUpTo': declinedUpTo?.toIso8601String(),
  };
}

typedef TimeOfDayValue = ({int hour, int minute});

class ReminderSettings {
  const ReminderSettings({
    this.activity = false,
    this.activityTime = (hour: 10, minute: 0),
    this.checkIn = false,
    this.checkInTime = (hour: 18, minute: 0),
    this.checkInSince,
  });

  factory ReminderSettings.fromJson(Map<String, Object?> json) =>
      ReminderSettings(
        activity: json['activity'] as bool? ?? false,
        activityTime: _time(json['activityTime']) ?? (hour: 10, minute: 0),
        checkIn: json['checkIn'] as bool? ?? false,
        checkInTime: _time(json['checkInTime']) ?? (hour: 18, minute: 0),
        checkInSince: json['checkInSince'] == null
            ? null
            : DateTime.parse(json['checkInSince'] as String),
      );

  final bool activity;
  final TimeOfDayValue activityTime;
  final bool checkIn;
  final TimeOfDayValue checkInTime;
  final DateTime? checkInSince;

  Map<String, Object?> toJson() => {
    'activity': activity,
    'activityTime': [activityTime.hour, activityTime.minute],
    'checkIn': checkIn,
    'checkInTime': [checkInTime.hour, checkInTime.minute],
    'checkInSince': checkInSince?.toIso8601String(),
  };

  ReminderSettings copyWith({
    bool? activity,
    TimeOfDayValue? activityTime,
    bool? checkIn,
    TimeOfDayValue? checkInTime,
    DateTime? Function()? checkInSince,
  }) => ReminderSettings(
    activity: activity ?? this.activity,
    activityTime: activityTime ?? this.activityTime,
    checkIn: checkIn ?? this.checkIn,
    checkInTime: checkInTime ?? this.checkInTime,
    checkInSince: checkInSince == null ? this.checkInSince : checkInSince(),
  );

  static TimeOfDayValue? _time(Object? value) {
    if (value is! List || value.length != 2) return null;
    return (hour: value[0] as int, minute: value[1] as int);
  }
}
