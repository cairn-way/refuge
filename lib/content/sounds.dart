import 'package:material_ui/material_ui.dart';

import 'package:refuge/content/bilingual.dart';

class AmbientSound {
  const AmbientSound(this.id, this.name, this.icon);

  final String id;
  final Bilingual name;
  final IconData icon;

  String get asset => 'sounds/$id.ogg';
}

const ambientSounds = [
  AmbientSound('waves', Bilingual('Vagues', 'Waves'), Icons.waves),
  AmbientSound('rain', Bilingual('Pluie', 'Rain'), Icons.water_drop_outlined),
  AmbientSound('stream', Bilingual('Ruisseau', 'Stream'), Icons.water),
  AmbientSound('breeze', Bilingual('Brise', 'Breeze'), Icons.air),
  AmbientSound(
    'fire',
    Bilingual('Feu de bois', 'Wood fire'),
    Icons.local_fire_department_outlined,
  ),
];

const sleepTimers = [null, 15, 30, 60];
