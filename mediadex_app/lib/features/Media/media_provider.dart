import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediadex_app/features/Media/media_service.dart';
import 'package:mediadex_app/features/Media/models/media.dart';

final mediaProvider = NotifierProvider<MediaManager, Media>(MediaManager.new);

class MediaManager extends Notifier<Media> {

  @override
  Media build() {
    throw Exception();
    // return Auth();
  }

  Future<List<Media>> fetchMedia(String token) async {
    try {
      return await getAllMedia(token);
    } catch (e) {
      throw Exception(e);
    }
  }
}