import 'package:signage_player/models/media_item.dart';

class MediaService {
  static List<MediaItem> getMediaList() {
    final json = {
      "result": [
        {
          "type": "image",
          "url":
              "https://images.pexels.com/photos/32417863/pexels-photo-32417863.jpeg",
        },
        {
          "type": "video",
          "url":
              "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
        },
        {
          "type": "image",
          "url":
              "https://images.pexels.com/photos/34213341/pexels-photo-34213341.jpeg",
        },
        {
          "type": "video",
          "url":
              "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
        },
        {
          "type": "image",
          "url":
              "https://images.pexels.com/photos/1103970/pexels-photo-1103970.jpeg",
        },
        {
          "type": "video",
          "url":
              "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
        },
      ],
    };

    return (json['result'] as List).map((e) => MediaItem.fromJson(e)).toList();
  }
}
