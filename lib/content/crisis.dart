import 'package:refuge/content/bilingual.dart';
import 'package:refuge/data/models.dart';

const crisisKinds = {
  CrisisKind.meltdown: Bilingual('Meltdown', 'Meltdown'),
  CrisisKind.shutdown: Bilingual('Shutdown', 'Shutdown'),
  CrisisKind.unsure: Bilingual('Je ne sais pas', 'Not sure'),
};

const crisisTriggers = {
  'noise': Bilingual('Bruit', 'Noise'),
  'light': Bilingual('Lumière', 'Light'),
  'crowd': Bilingual('Foule', 'Crowds'),
  'touch': Bilingual('Contact, vêtements', 'Touch, clothing'),
  'change': Bilingual('Changement imprévu', 'Unexpected change'),
  'social': Bilingual(
    'Échange social long ou difficile',
    'Long or hard social exchange',
  ),
  'demands': Bilingual(
    'Trop de demandes ou de tâches',
    'Too many demands or tasks',
  ),
  'conflict': Bilingual('Conflit', 'Conflict'),
  'sleep': Bilingual('Manque de sommeil', 'Lack of sleep'),
  'hunger': Bilingual('Faim, soif', 'Hunger, thirst'),
  'pain': Bilingual('Douleur, maladie', 'Pain, illness'),
};
