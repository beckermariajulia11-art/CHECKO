import 'package:shared_preferences/shared_preferences.dart';

/// Guarda se o usuário já viu o onboarding.
/// No Chrome usa o armazenamento local do navegador; no Android, o próprio app.
class OnboardingStorage {
  OnboardingStorage._();

  static const String _key = 'onboarding_done';

  static Future<bool> isDone() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_key) ?? false;
    } catch (_) {
      // Se não conseguir ler, mostra o onboarding (melhor do que travar).
      return false;
    }
  }

  static Future<void> markDone() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_key, true);
    } catch (_) {
      // Se não conseguir salvar, o onboarding só aparece de novo na próxima vez.
    }
  }
}
