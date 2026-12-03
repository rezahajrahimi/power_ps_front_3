import 'package:shared_preferences/shared_preferences.dart';

/// Open-source donation wallets (same as README).
class DonationWallets {
  static const tronTrc20 = 'TRHjr9TrMWtdQxrH72bCg5LJ2XQU9PkQEL';
  static const litecoin = 'ltc1qdapm3c45s6dngspmvhwen52ymf7mt5hcyxkfm';

  static const remindEveryDays = 5;
  static const _prefsKey = 'donation_prompt_last_shown_ms';

  /// Returns true when the donation dialog should be shown again.
  static Future<bool> shouldShowPrompt() async {
    final prefs = await SharedPreferences.getInstance();
    final lastMs = prefs.getInt(_prefsKey);
    if (lastMs == null) return true;

    final elapsed = DateTime.now().millisecondsSinceEpoch - lastMs;
    final intervalMs = remindEveryDays * 24 * 60 * 60 * 1000;
    return elapsed >= intervalMs;
  }

  static Future<void> markPromptShown() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKey, DateTime.now().millisecondsSinceEpoch);
  }
}
