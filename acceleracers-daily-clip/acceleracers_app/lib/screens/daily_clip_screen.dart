import 'dart:convert'; // For JSON parsing, taking info from clips.json - jsonDecode()
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart'; //video controllerm player, and progress indicator for the daily clip screen
import '../helper.dart'; //for day as int
import '../services/storage_service.dart';

class DailyClipScreen extends StatefulWidget {
  // dayOfYear is optional — if not passed it defaults to today
  final int? dayOfYear;
  const DailyClipScreen({super.key, this.dayOfYear});

  @override
  State<DailyClipScreen> createState() => _DailyClipScreenState();
}

class _DailyClipScreenState extends State<DailyClipScreen> {
  VideoPlayerController? _controller;
  String _clipTitle = '';
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadDailyClip();
  }

  Future<void> _loadDailyClip() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'lib/assets/clips.json',
      );
      final List<dynamic> clips = jsonDecode(jsonString);

      final int today = widget.dayOfYear ?? Helper.getDayOfYear();

      final clip = clips.firstWhere(
        (c) => c['dayOfYear'] == today,
        orElse: () => null,
      );
      //searches for the clip that matches the current day of the year, if it doesn't find one it returns null and sets error state to true to show the error message in the UI. If it does find a clip, it initializes the video player controller
      if (clip == null) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
        return;
      }

      _clipTitle = clip['title'];

      _controller = VideoPlayerController.asset(clip['file'])
        ..initialize().then((_) {
          setState(() => _isLoading = false);
          _controller!.play();
          // Record this day as watched in local storage
          StorageService.markDayWatched(today);
        });
    } catch (e) {
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
  //save memory when screen is closed. detroys video controller

  void _togglePlayPause() {
    if (_controller == null) return;
    setState(() {
      _controller!.value.isPlaying ? _controller!.pause() : _controller!.play();
    });
  }
  //pre made video toggle. Ctrl V from the video_player package example. toggles play and pause when the video is tapped.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
        title: const Text('Daily Clip'),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: Colors.red));
    }

    if (_hasError) {
      return const Center(
        child: Text(
          'No clip available for today.',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 24),
        // Clip title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            _clipTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Video player — tap to toggle play/pause
        GestureDetector(
          onTap: _togglePlayPause,
          child: AspectRatio(
            aspectRatio: _controller!.value.aspectRatio,
            child: VideoPlayer(_controller!),
          ),
        ),
        const SizedBox(height: 12),
        // Scrubable progress bar
        VideoProgressIndicator(
          _controller!,
          allowScrubbing: true,
          colors: const VideoProgressColors(
            playedColor: Colors.red,
            bufferedColor: Colors.grey,
            backgroundColor: Colors.black26,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        const SizedBox(height: 8),
        // Play / pause button
        IconButton(
          iconSize: 52,
          color: Colors.white,
          icon: Icon(
            _controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
          ),
          onPressed: _togglePlayPause,
        ),
      ],
    );
  }
}
