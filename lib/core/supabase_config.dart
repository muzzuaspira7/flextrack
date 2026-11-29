import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://zpbikdjuubjgayzhlazz.supabase.co';
  static const String supabasePublishableKey =
      'sb_publishable_2BpgKf0sC_Y2elS03vTisA_sFVXpCJn';
  static const String progressPhotosBucket = 'progress-photos';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      publishableKey: supabasePublishableKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
