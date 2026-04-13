/// IMPORTANT: Replace these values with your actual Supabase project credentials
/// Get them from: https://supabase.com → Your Project → Settings → API
class SupabaseConfig {
  static const String url =
      String.fromEnvironment('SUPABASE_URL', defaultValue: '');

  static const String anonKey =
      String.fromEnvironment('SUPABASE_ANON_KEY', defaultValue: '');
}
