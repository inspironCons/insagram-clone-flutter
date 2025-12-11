# Instagram Clone (Flutter Heavy UI Benchmark)

This project is a functional Instagram Clone built with **Flutter**. Its primary purpose is not just to mimic Instagram's features, but to serve as a **Heavy UI Benchmark** for Flutter's rendering engine.

It pushes the framework's limits by rendering large lists of mixed media—high-resolution images and auto-playing videos—simulating a real-world, data-intensive social media feed.

## 🎯 Project Goal

To evaluate and demonstrate Flutter's performance when handling:
*   **Complex Scroll Views:** Infinite scrolling lists with varied item heights and types.
*   **Heavy Media Rendering:** Simultaneous loading and caching of numerous network images (`cached_network_image`) and video players (`video_player`).
*   **State Management:** Efficient updates and invalidation using **Riverpod** in a resource-constrained environment.
*   **Architecture:** Implementation of Clean Architecture to ensure scalability without sacrificing UI performance.

## 🛠 Tech Stack

*   **Framework:** Flutter
*   **Language:** Dart
*   **State Management:** Riverpod (with Code Generation)
*   **Navigation:** GoRouter
*   **Architecture:** Clean Architecture (Feature-first)
*   **Backend:** Supabase (for Authentication & Database)
*   **Key Packages:**
    *   `video_player` & `visibility_detector` (Smart video playback)
    *   `cached_network_image` (Image optimization)
    *   `flutter_riverpod` (State)

## 🚀 Key Features

*   **Infinite Feed:** Seamless pagination of posts.
*   **Smart Video Playback:** Videos auto-play/pause based on visibility to manage resources.
*   **Optimized Caching:** Aggressive image caching strategies.
*   **Clean Architecture:** Strict separation of Domain, Data, and Presentation layers.

## 🏁 Getting Started

1.  **Clone the repository.**
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the development build:**
    ```bash
    flutter run -t lib/main_dev.dart
    ```

## 📱 Build for Release

To experience the true performance (without debug overhead):

```bash
flutter build apk --release -t lib/main_dev.dart
```

*Note: The generated APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.*