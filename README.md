# 📖 StoryBuddy

**StoryBuddy** is a magical reading companion for children, designed to make storytelling interactive, engaging, and educational. With a friendly animated buddy and integrated quizzes, it helps young readers develop comprehension skills while having fun!

## ✨ Features

- **🦁 Interactive Buddy:** Meet your new reading friend who stays with you throughout every story!
- **🗣️ Text-to-Speech (TTS):** Professional-grade narration that reads stories aloud, helping children follow along.
- **🧠 Interactive Quizzes:** Test comprehension with fun multiple-choice questions at the end of each story.
- **🎉 Rewards & Celebration:** Interactive success screens with confetti and haptic feedback to celebrate learning milestones.
- **🌈 Beautiful UI:** A vibrant, kid-friendly design with smooth animations and delightful transitions.
- **📱 Multi-platform:** Built with Flutter to run seamlessly on Android and iOS.

## 🛠️ Tech Stack

- **Framework:** [Flutter](https://flutter.dev)
- **State Management:** [Riverpod](https://riverpod.dev)
- **Animations:** [Lottie](https://pub.dev/packages/lottie), [animate_do](https://pub.dev/packages/animate_do)
- **TTS:** [flutter_tts](https://pub.dev/packages/flutter_tts)
- **Haptics:** [vibration](https://pub.dev/packages/vibration)
- **Effects:** [confetti](https://pub.dev/packages/confetti)
- **Fonts:** [Google Fonts](https://pub.dev/packages/google_fonts)

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest version recommended)
- Android Studio / VS Code with Flutter extension
- An emulator or physical device

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/bossdevhere/story-buddy.git
   cd storybuddy
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```text
lib/
├── models/         # Data models (Story)
├── providers/      # State management (Riverpod)
├── screens/        # UI Screens (Home, Story, Quiz, Success)
├── theme/          # App theme and styling
├── widgets/        # Reusable UI components (BuddyWidget)
└── datarequired/   # Local assets and images
```

## 🤝 Contributing

Contributions are welcome! Feel free to open an issue or submit a pull request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details (if applicable).

---
Made with ❤️ for young readers.
