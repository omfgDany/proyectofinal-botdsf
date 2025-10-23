// lib/utils/video_repository.dart
import 'package:flutter/services.dart' show rootBundle;
import 'modelo.dart';

/// Repository to load video items from a bundled JSON asset.
/// Note: Public API and defaults are kept as-is to avoid breaking changes.
class VideoRepository {
  final String assetPath;
  VideoRepository({this.assetPath = 'assets/reproductor.json'});

  /// Loads and parses the JSON asset into a list of VideoItem objects.
  Future<List<VideoItem>> cargar() async {
    final raw = await rootBundle.loadString(assetPath);
    return VideoItem.listFromAssetJsonString(raw);
  }
}

