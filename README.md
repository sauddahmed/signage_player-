# 📺 Signage Media Player (Flutter Assignment)

## 🚀 Overview

This project is a **Flutter-based Signage Media Player** that displays images and videos in a continuous loop using a predefined JSON content list.

The application automatically switches between media items every **10 seconds**, mimicking a real-world digital signage display system.

---

## 🎯 Features

* 📸 Displays **network images**
* 🎥 Plays **network videos**
* 🔁 **Auto-looping playlist**
* ⏱️ Each media item runs for exactly **10 seconds**
* ▶️ Videos **auto-play without user interaction**
* 🔄 Videos loop to avoid blank screens
* 🖥️ **Fullscreen UI** with no controls (as per requirements)

---

## 🧠 Approach & Implementation

### 1. Data Handling

* Media content is defined using a **JSON structure**
* Converted into Dart objects using a `MediaItem` model

### 2. Media Rendering

* Images are displayed using `Image.network`
* Videos are handled using the `video_player` package

### 3. Playback Control

* A `Timer.periodic` is used to switch media every 10 seconds
* Playlist loops using modulo logic:

  ```dart
  currentIndex = (currentIndex + 1) % mediaList.length;
  ```

### 4. Video Handling

* Videos:

  * Auto-play on load
  * Loop continuously within the 10-second window
* Proper disposal of `VideoPlayerController` to avoid memory leaks

### 5. State Management

* Used Flutter’s built-in `StatefulWidget`
* No external state management libraries (as per constraints)

---

## 📂 Project Structure

```
lib/
 ├── models/
 │    └── media_item.dart
 ├── services/
 │    └── media_service.dart
 ├── screens/
 │    └── player_screen.dart
 ├── widgets/
 │    └── media_widget.dart
 └── main.dart
```

---

## ⚙️ How to Run the Project

### 1. Clone the repository

```bash
git clone https://github.com/sauddahmed/signage_player-.git
cd signage_player
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run the app

```bash
flutter run
```

---

## 📦 Dependencies

* [`video_player`](https://pub.dev/packages/video_player)

---

## ⚠️ Assumptions

* Media URLs used are publicly accessible and compatible with mobile streaming
* Videos may be shorter than 10 seconds, hence looping is enabled for smooth playback
* No user interaction is required as per assignment instructions

---

## 🛠️ Challenges Faced

* Some public video URLs returned **403 errors** due to restricted access
* Resolved by using **Flutter-hosted and publicly accessible video assets**
* Ensured proper lifecycle management of video controllers to prevent crashes

---

## ✅ Expected Behavior

```
Image → 10s  
Video → 10s  
Image → 10s  
Video → 10s  
... (loops indefinitely)
```

---

## 📌 Notes

* No animations or transitions were added (as per constraints)
* Clean and modular code structure was followed for readability and scalability

---

## 👨‍💻 Author

**Mohammed Saud Ahmed**
