import 'dart:async';
import 'package:flutter/material.dart';

import '../models/media_item.dart';
import '../services/media_service.dart';
import '../widgets/media_widget.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  List<MediaItem> mediaList = [];
  int currentIndex = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    // Load media list
    mediaList = MediaService.getMediaList();

    // Start auto-play timer
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (mediaList.isEmpty) return;

      setState(() {
        // Move to next item and loop back
        currentIndex = (currentIndex + 1) % mediaList.length;
      });
    });
  }

  @override
  void dispose() {
    // VERY IMPORTANT: prevent memory leaks
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // If no data
    if (mediaList.isEmpty) {
      return const Scaffold(body: Center(child: Text("No media available")));
    }

    return Scaffold(
      backgroundColor: Colors.black, // better for video/image display
      body: SizedBox.expand(child: MediaWidget(item: mediaList[currentIndex])),
    );
  }
}
