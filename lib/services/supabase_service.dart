import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String _urlKey = 'supabase_url';
  static const String _anonKey = 'supabase_anon_key';

  static Future<bool> isConfigured() async {
    final prefs = await SharedPreferences.getInstance();
    final url = prefs.getString(_urlKey);
    final anonKey = prefs.getString(_anonKey);
    return url != null && anonKey != null;
  }

  static Future<void> saveConfig(String url, String anonKey) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_urlKey, url);
    await prefs.setString(_anonKey, anonKey);
  }

  static Future<Map<String, String?>> getConfig() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'url': prefs.getString(_urlKey),
      'anonKey': prefs.getString(_anonKey),
    };
  }

  static Future<void> initialize() async {
    final config = await getConfig();
    if (config['url'] != null && config['anonKey'] != null) {
      try {
        await Supabase.initialize(
          url: config['url']!,
          anonKey: config['anonKey']!,
        );
      } catch (e) {
        // Already initialized or invalid config
        // If it's already initialized, we might need a way to re-init with new config
        // Supabase-flutter doesn't easily support re-initialization.
        // We'll just catch the error and hope for the best if it's already initialized.
      }
    }
  }
}
