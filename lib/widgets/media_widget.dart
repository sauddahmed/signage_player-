import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/media_item.dart';

class MediaWidget extends StatefulWidget {
  final MediaItem item;

  const MediaWidget({super.key, required this.item});

  @override
  State<MediaWidget> createState() => _MediaWidgetState();
}

class _MediaWidgetState extends State<MediaWidget> {
  VideoPlayerController? controller;

  @override
  void initState() {
    super.initState();

    if (widget.item.type == "video") {
      controller = VideoPlayerController.network(widget.item.url)
        ..initialize().then((_) {
          if (mounted) {
            setState(() {});
            controller!.play();
          }
        });
    }
  }

  // ✅ 👉 ADD IT RIGHT HERE (inside State class)
  @override
  void didUpdateWidget(covariant MediaWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.item.url != widget.item.url) {
      controller?.dispose();

      if (widget.item.type == "video") {
        controller = VideoPlayerController.network(widget.item.url)
          ..initialize().then((_) {
            if (mounted) {
              setState(() {});
              controller!.play();
            }
          });
      }
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.item.type == "image") {
      return Image.network(
        widget.item.url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      );
    } else {
      if (controller != null && controller!.value.isInitialized) {
        return FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: controller!.value.size.width,
            height: controller!.value.size.height,
            child: VideoPlayer(controller!),
          ),
        );
      } else {
        return const Center(child: CircularProgressIndicator());
      }
    }
  }
}
