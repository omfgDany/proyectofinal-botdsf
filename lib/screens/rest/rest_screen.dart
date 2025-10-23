// lib/screens/rest/rest_screen.dart
import 'dart:typed_data';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:app1920/constantes.dart' as cons;

import '../../utils/video_repository.dart';
import '../../utils/modelo.dart';
import '../../widgets/video_player_dialog.dart';

class RestScreen extends StatefulWidget {
  const RestScreen({super.key});

  @override
  State<RestScreen> createState() => _RestScreenState();
}

class _RestScreenState extends State<RestScreen> {
  // Single JSON: reproductor.json
  final repo = VideoRepository(assetPath: 'assets/reproductor.json');
  late final Future<List<VideoItem>> _future = repo.cargar();
  final _pageCtrl = PageController();

  // Thumbnail cache by URL
  final Map<String, Uint8List?> _thumbCache = {};

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  // Try to generate the thumbnail with video_thumbnail (Android/iOS)
  Future<Uint8List?> _thumbFromUrl(String url) async {
    if (kIsWeb || Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      return null; // not supported by the plugin on desktop/web
    }
    if (_thumbCache.containsKey(url)) return _thumbCache[url];
    try {
      final bytes = await VideoThumbnail.thumbnailData(
        video: url,
        imageFormat: ImageFormat.JPEG,
        maxWidth: 640,
        quality: 60,
      );
      _thumbCache[url] = bytes;
      return bytes;
    } catch (_) {
      _thumbCache[url] = null;
      return null;
    }
  }

  // Cover: poster_url -> thumbnail (Android/iOS) -> gradient
  Widget _buildCover(VideoItem v) {
    // 1) Use poster_url if provided in JSON (now exposed in your model)
    if (v.posterUrl != null && v.posterUrl!.isNotEmpty) {
      return Stack(
        fit: StackFit.expand,
        children: [
          Image.network(v.posterUrl!, fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.35)),
        ],
      );
    }

    // 2) Thumbnail generated from video (Android/iOS only)
    return FutureBuilder<Uint8List?>(
      future: _thumbFromUrl(v.playableUrl),
      builder: (context, snap) {
        if (snap.hasData && snap.data != null) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.memory(snap.data!, fit: BoxFit.cover),
              Container(color: Colors.black.withOpacity(0.35)),
            ],
          );
        }
        // 3) Fallback
        return const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0B1440), Color(0xFF0E2A8A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cons.azulOscuroFondo,
      appBar: AppBar(
        backgroundColor: cons.azulOscuroNav,
        foregroundColor: cons.blanco,
        title: const Text('Rest'),
      ),
      body: FutureBuilder<List<VideoItem>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Failed to load videos: ${snap.error}',
                  style: const TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final items = snap.data ?? const <VideoItem>[];
          if (items.isEmpty) {
            return const Center(
              child: Text('No videos', style: TextStyle(color: Colors.white70)),
            );
          }

          // Vertical feed “tabs-like”
          return PageView.builder(
            controller: _pageCtrl,
            scrollDirection: Axis.vertical,
            itemCount: items.length,
            itemBuilder: (context, i) {
              final v = items[i];
              return Stack(
                fit: StackFit.expand,
                children: [
                  _buildCover(v),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.24),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white12),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              v.titulo,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${v.fuente} • ${v.autor}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                ElevatedButton.icon(
                                  onPressed: () => VideoPlayerDialog.show(context, item: v),
                                  icon: const Icon(Icons.play_arrow),
                                  label: const Text('Play'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: Colors.white24),
                                    foregroundColor: Colors.white70,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('Details'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Swipe up/down for more',
                              style: TextStyle(color: Colors.white38, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
