import 'package:refuge/data/models.dart';
import 'package:refuge/services/notifications.dart';

class FakeScheduler implements ReminderScheduler {
  final dailies = <int, TimeOfDayValue>{};
  final onces = <int, DateTime>{};

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> daily(int id, TimeOfDayValue time, ReminderMessage m) async =>
      dailies[id] = time;

  @override
  Future<void> once(int id, DateTime at, ReminderMessage m) async =>
      onces[id] = at;

  @override
  Future<void> cancel(int id) async {
    dailies.remove(id);
    onces.remove(id);
  }
}
