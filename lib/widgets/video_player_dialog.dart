// lib/widgets/video_player_dialog.dart
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../utils/modelo.dart';

class VideoPlayerDialog extends StatefulWidget {
  final VideoItem item;
  const VideoPlayerDialog({super.key, required this.item});

  static Future<void> show(BuildContext context, {required VideoItem item}) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => VideoPlayerDialog(item: item),
      ),
    );
  }

  @override
  State<VideoPlayerDialog> createState() => _VideoPlayerDialogState();
}

class _VideoPlayerDialogState extends State<VideoPlayerDialog> {
  VideoPlayerController? _controller;
  bool _ready = false;

  // Skip step for forward/rewind
  static const Duration _skip = Duration(seconds: 10);

  void _tickListener() {
    if (!mounted) return;
    setState(() {}); // refresh elapsed/remaining continuously
  }

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final url = widget.item.playableUrl;
    final c = VideoPlayerController.networkUrl(Uri.parse(url));
    c.setLooping(true);
    await c.initialize();
    await c.play();
    c.addListener(_tickListener);
    if (mounted) {
      setState(() {
        _controller = c;
        _ready = true;
      });
    }
  }

  @override
  void dispose() {
    _controller?.removeListener(_tickListener);
    _controller?.dispose();
    super.dispose();
  }

  void _toggle() {
    final c = _controller;
    if (c == null) return;
    c.value.isPlaying ? c.pause() : c.play();
    setState(() {});
  }

  void _seekRelative(Duration offset) {
    final c = _controller;
    if (c == null) return;
    final duration = c.value.duration;
    var target = c.value.position + offset;
    if (target < Duration.zero) target = Duration.zero;
    if (target > duration) target = duration;
    c.seekTo(target);
  }

  String _fmt(Duration d) {
    final mm = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hh = d.inHours;
    return hh > 0 ? '$hh:$mm:$ss' : '$mm:$ss';
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    final bool showPlayer = _ready && c != null;
    final position = showPlayer ? c.value.position : Duration.zero;
    final total = showPlayer ? c.value.duration : Duration.zero;
    final remaining = total - position > Duration.zero ? total - position : Duration.zero;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(widget.item.titulo, style: const TextStyle(color: Colors.white)),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (showPlayer)
            Center(
              child: AspectRatio(
                aspectRatio: c!.value.aspectRatio,
                child: GestureDetector(
                  onTap: _toggle,
                  child: VideoPlayer(c),
                ),
              ),
            )
          else
            const Center(child: CircularProgressIndicator()),

          if (showPlayer)
            Positioned(
              left: 16,
              right: 16,
              bottom: 12, // lowered controls
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Single row: elapsed | controls | remaining
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Elapsed time (bottom-left)
                      Text(
                        _fmt(position),
                        style: const TextStyle(color: Colors.white70),
                      ),

                      // Controls centered with slight transparency
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              tooltip: 'Rewind 10s',
                              onPressed: () => _seekRelative(-_skip),
                              icon: Icon(Icons.replay_10, color: Colors.white.withOpacity(0.8)),
                              iconSize: 34,
                            ),
                            const SizedBox(width: 6),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.14), // subtle translucent circle
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                tooltip: c.value.isPlaying ? 'Pause' : 'Play',
                                onPressed: _toggle,
                                icon: Icon(
                                  c.value.isPlaying ? Icons.pause : Icons.play_arrow,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                                iconSize: 44,
                              ),
                            ),
                            const SizedBox(width: 6),
                            IconButton(
                              tooltip: 'Forward 10s',
                              onPressed: () => _seekRelative(_skip),
                              icon: Icon(Icons.forward_10, color: Colors.white.withOpacity(0.8)),
                              iconSize: 34,
                            ),
                          ],
                        ),
                      ),

                      // Remaining time (bottom-right, always visible)
                      Text(
                        '-${_fmt(remaining)}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
