import 'package:shared_preferences/shared_preferences.dart';

/// 입금 계좌, 송금 링크처럼 간단한 설정값 저장
class AppPrefs {
  static const _accountKey = 'account_info';
  static const _kakaoKey = 'kakaopay_link';

  static Future<String> _load(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key) ?? '';
  }

  static Future<void> _save(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  static Future<String> loadAccount() => _load(_accountKey);
  static Future<void> saveAccount(String v) => _save(_accountKey, v);

  static Future<String> loadKakaoLink() => _load(_kakaoKey);
  static Future<void> saveKakaoLink(String v) => _save(_kakaoKey, v);
}

/// 송금 링크를 메시지에 넣을 수 있는 형태로 정리
class PayLinks {
  /// 카카오페이: 송금코드 링크 (https://qr.kakaopay.com/...)
  static String? kakao(String raw) {
    var v = raw.trim();
    if (v.isEmpty) return null;
    if (!v.startsWith('http')) v = 'https://$v';
    return v.contains('kakaopay.com') ? v : null;
  }
}
