import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'admin_provider.g.dart';

// Admin PIN - in production, store this in Supabase with proper auth
// Change this to your own secret PIN
const String _adminPin = '1234'; // TODO: Change this before production
const String _adminKey = 'is_admin_authenticated';

@riverpod
class AdminAuth extends _$AdminAuth {
  @override
  Future<bool> build() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_adminKey) ?? false;
  }

  Future<bool> authenticate(String pin) async {
    if (pin == _adminPin) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_adminKey, true);
      state = const AsyncData(true);
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_adminKey, false);
    state = const AsyncData(false);
  }
}
