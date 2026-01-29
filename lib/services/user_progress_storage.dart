import 'package:shared_preferences/shared_preferences.dart';

class UserProgressStorage {
  static const _nameKey = 'user_name';
  static const _dateKey = 'start_date';

  Future<void> save(String name, DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
    await prefs.setInt(_dateKey, date.millisecondsSinceEpoch);
  }

  Future<(String?, DateTime?)> load() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_nameKey);
    final millis = prefs.getInt(_dateKey);

    if (millis == null) return (name, null);
    return (name, DateTime.fromMillisecondsSinceEpoch(millis));
  }
}
