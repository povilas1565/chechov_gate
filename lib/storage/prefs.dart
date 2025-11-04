import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class Prefs {
  static Future<SharedPreferences> _i() => SharedPreferences.getInstance();

  static Future<void> ensureDefaults() async {
    final sp = await _i();
    final saved = sp.getString(kPrefPhone);
    if (saved == null || saved.trim().isEmpty) {
      await sp.setString(kPrefPhone, kDefaultPhone);
    }
  }

  static Future<String> getPhone() async {
    final sp = await _i();
    return sp.getString(kPrefPhone) ?? kDefaultPhone;
  }

  static Future<void> setPhone(String v) async {
    final sp = await _i();
    await sp.setString(kPrefPhone, v);
  }

  static Future<bool> getDirect() async {
    final sp = await _i();
    return sp.getBool(kPrefDirect) ?? true;
  }

  static Future<void> setDirect(bool v) async {
    final sp = await _i();
    await sp.setBool(kPrefDirect, v);
  }

  static Future<bool> getDual() async {
    final sp = await _i();
    return sp.getBool(kPrefDual) ?? false;
  }

  static Future<void> setDual(bool v) async {
    final sp = await _i();
    await sp.setBool(kPrefDual, v);
  }

  static Future<int> getDelay() async {
    final sp = await _i();
    return sp.getInt(kPrefDelay) ?? 700;
  }

  static Future<void> setDelay(int v) async {
    final sp = await _i();
    await sp.setInt(kPrefDelay, v);
  }

  static Future<String> getSmsText() async {
    final sp = await _i();
    return sp.getString(kPrefSmsText) ?? 'open';
  }

  static Future<void> setSmsText(String v) async {
    final sp = await _i();
    await sp.setString(kPrefSmsText, v);
  }

  static Future<String> getSmsPrefix() async {
    final sp = await _i();
    return sp.getString(kPrefSmsPrefix) ?? '';
  }

  static Future<void> setSmsPrefix(String v) async {
    final sp = await _i();
    await sp.setString(kPrefSmsPrefix, v);
  }

  static Future<String> getSmsSuffix() async {
    final sp = await _i();
    return sp.getString(kPrefSmsSuffix) ?? '';
  }

  static Future<void> setSmsSuffix(String v) async {
    final sp = await _i();
    await sp.setString(kPrefSmsSuffix, v);
  }

  static Future<bool> getSilentSms() async {
    final sp = await _i();
    return sp.getBool(kPrefSilentSms) ?? false;
  }

  static Future<void> setSilentSms(bool v) async {
    final sp = await _i();
    await sp.setBool(kPrefSilentSms, v);
  }
}
