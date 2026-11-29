import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../supabase_config.dart';

class SupabaseStorageService {
  final SupabaseClient _client;

  SupabaseStorageService({SupabaseClient? client})
      : _client = client ?? SupabaseConfig.client;

  String get _bucket => SupabaseConfig.progressPhotosBucket;

  /// Uploads user progress photo to `progress-photos/<userId>/<fileName>`
  Future<String> uploadProgressPhoto({
    required String userId,
    required Uint8List bytes,
    required String fileExtension,
  }) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path = '$userId/$timestamp.$fileExtension';

    await _client.storage.from(_bucket).uploadBinary(
          path,
          bytes,
          fileOptions: FileOptions(
            contentType: 'image/$fileExtension',
            upsert: false,
          ),
        );

    return path;
  }

  /// Creates a signed URL for a private progress photo valid for [expiresInSeconds]
  Future<String> getSignedPhotoUrl(
    String path, {
    int expiresInSeconds = 3600,
  }) async {
    return await _client.storage
        .from(_bucket)
        .createSignedUrl(path, expiresInSeconds);
  }

  /// Deletes a progress photo by path
  Future<void> deleteProgressPhoto(String path) async {
    await _client.storage.from(_bucket).remove([path]);
  }
}
