import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static SupabaseClient? _client;
  
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://sytlsoorxxooflkmigvd.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN5dGxzb29yeHhvb2Zsa21pZ3ZkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE5MTE4MDEsImV4cCI6MjA3NzQ4NzgwMX0.zb5xIpTDw3JVSOpuFXWj8FOo4J3N46WhoOQ8hVdirDg',
    );
    _client = Supabase.instance.client;
    print("✅ Supabase initialisé");
  }
  
  static SupabaseClient get client {
    if (_client == null) {
      throw Exception("Supabase n'est pas initialisé");
    }
    return _client!;
  }
}