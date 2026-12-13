import 'package:flutter/animation.dart';

import 'package:refuge/content/bilingual.dart';
import 'package:refuge/content/exercises.dart';

enum BreathKind { inhale, topUp, exhale }

class BreathPhase {
  const BreathPhase(this.kind, this.seconds);

  final BreathKind kind;
  final double seconds;
}

class BreathingProtocol implements SoothingExercise {
  const BreathingProtocol({
    required this.id,
    required this.name,
    required this.summary,
    required this.instructions,
    required this.phases,
    required this.minutes,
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
  final List<BreathPhase> phases;
  final int minutes;
  @override
  final String evidenceId;

  double get cycleSeconds => phases.fold(0, (sum, p) => sum + p.seconds);

  Duration get cycle => Duration(milliseconds: (cycleSeconds * 1000).round());

  @override
  Duration get duration => Duration(minutes: minutes);

  bool get _hasTopUp => phases.any((p) => p.kind == BreathKind.topUp);

  (BreathKind, double) phaseAt(double secondsIntoCycle) {
    var start = 0.0;
    for (final phase in phases) {
      if (secondsIntoCycle < start + phase.seconds) {
        return (phase.kind, (secondsIntoCycle - start) / phase.seconds);
      }
      start += phase.seconds;
    }
    return (phases.last.kind, 1);
  }

  double secondsLeftAt(double secondsIntoCycle) {
    var end = 0.0;
    for (final phase in phases) {
      end += phase.seconds;
      if (secondsIntoCycle < end) return end - secondsIntoCycle;
    }
    return 0;
  }

  double lungVolume(BreathKind kind, double progress) {
    final p = Curves.easeInOut.transform(progress.clamp(0, 1));
    final inhaleTop = _hasTopUp ? 0.8 : 1.0;
    return switch (kind) {
      BreathKind.inhale => p * inhaleTop,
      BreathKind.topUp => inhaleTop + (1 - inhaleTop) * p,
      BreathKind.exhale => 1 - p,
    };
  }
}

const breathingProtocols = [
  BreathingProtocol(
    id: 'slow_breathing',
    name: Bilingual('Respiration lente', 'Slow breathing'),
    summary: Bilingual(
      'Six respirations par minute, 5 minutes.',
      'Six breaths a minute, 5 minutes.',
    ),
    instructions: Bilingual(
      "Inspirez par le nez quand le cercle grandit ou que la courbe monte, expirez quand ils redescendent. Ne forcez pas. Si le rythme vous gêne, respirez un peu plus vite. L'important est de ralentir.",
      'Breathe in through your nose while the circle grows or the wave rises, breathe out while they come back down. Do not force it. If the pace is uncomfortable, go a little faster. What counts is slowing down.',
    ),
    phases: [
      BreathPhase(BreathKind.inhale, 5),
      BreathPhase(BreathKind.exhale, 5),
    ],
    minutes: 5,
    evidenceId: 'slow_breathing',
  ),
  BreathingProtocol(
    id: 'cyclic_sighing',
    name: Bilingual('Soupir cyclique', 'Cyclic sighing'),
    summary: Bilingual(
      'Double inspiration, longue expiration, 5 minutes.',
      'Double inhale, long exhale, 5 minutes.',
    ),
    instructions: Bilingual(
      "Inspirez par le nez, puis prenez une seconde inspiration courte pour remplir complètement les poumons. Expirez ensuite lentement par la bouche, jusqu'au bout. Le cercle ou la courbe donne un rythme indicatif. Gardez une expiration plus longue que l'inspiration.",
      'Breathe in through your nose, then take a second short breath in to fill your lungs completely. Then breathe out slowly through your mouth, all the way. The circle or the wave gives a suggested pace. Keep the exhale longer than the inhale.',
    ),
    phases: [
      BreathPhase(BreathKind.inhale, 3),
      BreathPhase(BreathKind.topUp, 1),
      BreathPhase(BreathKind.exhale, 6),
    ],
    minutes: 5,
    evidenceId: 'cyclic_sighing',
  ),
];

BreathingProtocol? protocolById(String id) {
  for (final p in breathingProtocols) {
    if (p.id == id) return p;
  }
  return null;
}
