import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:refuge/content/breathing.dart';
import 'package:refuge/content/evidence.dart';
import 'package:refuge/content/exercises.dart';
import 'package:refuge/content/questionnaires.dart';
import 'package:refuge/content/relaxation.dart';
import 'package:refuge/content/voice.dart';

void main() {
  group('questionnaires', () {
    test('PHQ-9 has 9 items scored 0 to 27', () {
      expect(phq9.items, hasLength(9));
      expect(phq9.maxScore, 27);
      expect(phq9.safetyItem, 8);
    });

    test('GAD-7 has 7 items scored 0 to 21', () {
      expect(gad7.items, hasLength(7));
      expect(gad7.maxScore, 21);
    });

    test('AQ-10 scores one point per item in the autistic direction', () {
      expect(aq10.maxScore, 10);
      expect(aq10.referralThreshold, 6);
      expect(aq10.recallDays, isNull);
      expect(aq10.band(10), isNull);
      expect(aq10.scoreOf(List.filled(10, 0)), 4);
      expect(aq10.scoreOf(List.filled(10, 3)), 6);
      expect(aq10.scoreOf([1, 2, 2, 2, 2, 2, 1, 1, 2, 1]), 10);
      expect(aq10.scoreOf([2, 1, 1, 1, 1, 1, 2, 2, 1, 2]), 0);
    });

    test('PHQ-9 severity bands follow Kroenke 2001', () {
      expect(phq9.band(4)!.label.en, 'minimal');
      expect(phq9.band(5)!.label.en, 'mild');
      expect(phq9.band(10)!.label.en, 'moderate');
      expect(phq9.band(15)!.label.en, 'moderately severe');
      expect(phq9.band(20)!.label.en, 'severe');
      expect(phq9.band(27)!.label.en, 'severe');
    });

    test('GAD-7 severity bands follow Spitzer 2006', () {
      expect(gad7.band(0)!.label.en, 'minimal');
      expect(gad7.band(9)!.label.en, 'mild');
      expect(gad7.band(14)!.label.en, 'moderate');
      expect(gad7.band(21)!.label.en, 'severe');
    });
  });

  group('breathing', () {
    test('a phase counts down to its end', () {
      final sighing = protocolById('cyclic_sighing')!;
      expect(sighing.secondsLeftAt(0), 3);
      expect(sighing.secondsLeftAt(3.25), 0.75);
      expect(sighing.secondsLeftAt(4), 6);
      expect(sighing.secondsLeftAt(10), 0);
    });

    final slow = protocolById('slow_breathing')!;
    final sigh = protocolById('cyclic_sighing')!;

    test('slow breathing runs at six breaths a minute', () {
      expect(60 / slow.cycleSeconds, 6);
    });

    test('cyclic sighing exhales longer than it inhales', () {
      final inhale = sigh.phases
          .where((p) => p.kind != BreathKind.exhale)
          .fold(0.0, (s, p) => s + p.seconds);
      final exhale = sigh.phases
          .where((p) => p.kind == BreathKind.exhale)
          .fold(0.0, (s, p) => s + p.seconds);
      expect(exhale, greaterThan(inhale));
    });

    test('phases follow each other through the cycle', () {
      expect(sigh.phaseAt(0).$1, BreathKind.inhale);
      expect(sigh.phaseAt(3.5).$1, BreathKind.topUp);
      expect(sigh.phaseAt(5).$1, BreathKind.exhale);
      expect(sigh.phaseAt(9.99).$1, BreathKind.exhale);
    });

    test('lungs are full at the top and empty at the bottom', () {
      expect(slow.lungVolume(BreathKind.inhale, 0), 0);
      expect(slow.lungVolume(BreathKind.inhale, 1), 1);
      expect(slow.lungVolume(BreathKind.exhale, 1), 0);
      expect(sigh.lungVolume(BreathKind.inhale, 1), closeTo(0.8, 1e-9));
      expect(sigh.lungVolume(BreathKind.topUp, 1), 1);
    });
  });

  group('progressive relaxation', () {
    const pmr = progressiveRelaxation;

    test('lasts about five minutes', () {
      expect(pmr.duration.inSeconds, inInclusiveRange(270, 330));
    });

    test('tenses then releases each group in turn', () {
      expect(pmr.momentAt(0)!.phase, MusclePhase.tense);
      expect(pmr.momentAt(pmr.tenseSeconds + 0.1)!.phase, MusclePhase.release);
      final second = pmr.momentAt(
        (pmr.tenseSeconds + pmr.releaseSeconds).toDouble(),
      )!;
      expect(second.group, 1);
      expect(second.phase, MusclePhase.tense);
      expect(second.left, pmr.tenseSeconds);
    });

    test('ends after the last group', () {
      expect(pmr.momentAt(pmr.duration.inSeconds - 0.1)!.group, 7);
      expect(pmr.momentAt(pmr.duration.inSeconds.toDouble()), isNull);
    });
  });

  test('every tool links to existing evidence with references', () {
    final ids = [
      for (final e in soothingExercises) e.evidenceId,
      'exposure',
      'problem_solving',
      for (final q in questionnaires) q.evidenceId,
      'behavioural_activation',
      'thought_record',
      'self_compassion',
      'imagined_place',
      'self_messages',
    ];
    for (final id in ids) {
      expect(evidenceById(id).references, isNotEmpty, reason: id);
    }
  });

  group('spoken guidance', () {
    test('every line is recorded in every language', () {
      for (final language in voiceLanguages) {
        for (final line in voiceLines.keys) {
          expect(
            File('assets/${voiceAsset(line, language)}').existsSync(),
            isTrue,
            reason: '$language $line',
          );
        }
      }
    });

    test('every exercise and muscle group has its lines', () {
      for (final exercise in soothingExercises) {
        expect(voiceLines, contains('intro_${exercise.id}'));
      }
      final groups = progressiveRelaxation.groups.map((g) => g.id).toList();
      expect(groups.toSet(), hasLength(groups.length));
      for (final group in groups) {
        expect(voiceLines, contains('tense_$group'));
      }
    });
  });
}
