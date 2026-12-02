import 'package:shared_preferences/shared_preferences.dart';

/// 정산하는 본인의 이름 (기본값 '나', 바꾸면 폰에 저장됨)
class Me {
  static const _key = 'my_name';
  static String name = '나';

  /// 앱 시작할 때 저장된 이름 불러오기
  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key)?.trim() ?? '';
    if (saved.isNotEmpty) name = saved;
  }

  static Future<void> save(String value) async {
    name = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, value);
  }
}
