import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:vibration/vibration.dart';
import '../models/story.dart';

enum AppState { idle, loading, reading, quiz, success, error }

class StoryState {
  final AppState status;
  final List<Story> stories;
  final Story? currentStory;
  final String? errorMessage;
  final bool? isCorrect;
  final bool showConfetti;

  StoryState({
    this.status = AppState.idle,
    this.stories = const [],
    this.currentStory,
    this.errorMessage,
    this.isCorrect,
    this.showConfetti = false,
  });

  StoryState copyWith({
    AppState? status,
    List<Story>? stories,
    Story? currentStory,
    String? errorMessage,
    bool? isCorrect,
    bool? showConfetti,
  }) {
    return StoryState(
      status: status ?? this.status,
      stories: stories ?? this.stories,
      currentStory: currentStory ?? this.currentStory,
      errorMessage: errorMessage ?? this.errorMessage,
      isCorrect: isCorrect ?? this.isCorrect,
      showConfetti: showConfetti ?? this.showConfetti,
    );
  }
}

class StoryNotifier extends StateNotifier<StoryState> {
  final FlutterTts _tts = FlutterTts();
  bool _isInitialized = false;

  StoryNotifier() : super(StoryState()) {
    _loadStories();
    // Give the system a moment to breathe before binding TTS
    Future.delayed(const Duration(seconds: 1), () => _setupTts());
  }

  Future<void> _loadStories() async {
    try {
      final String response = await rootBundle.loadString('assets/stories.json');
      final List<dynamic> data = json.decode(response);
      final stories = data.map((json) => Story.fromJson(json)).toList();
      state = state.copyWith(stories: stories);
    } catch (e) {
      state = state.copyWith(status: AppState.error, errorMessage: "Could not load stories.");
    }
  }

  Future<void> _setupTts() async {
    if (_isInitialized) return;
    try {
      // Explicitly set engine for Android stability
      try {
        await _tts.setEngine("com.google.android.tts");
      } catch (_) {}
      
      await _tts.awaitSpeakCompletion(false);
      await _tts.setPitch(1.0);
      await _tts.setSpeechRate(0.5);
      await _tts.setVolume(1.0);
      await _tts.setSharedInstance(true);

      _tts.setCompletionHandler(() {
        if (mounted && state.status == AppState.reading) {
          state = state.copyWith(status: AppState.quiz);
        }
      });
      
      _tts.setErrorHandler((msg) {
        if (mounted && state.status == AppState.reading) {
           state = state.copyWith(status: AppState.quiz);
        }
      });

      _isInitialized = true;
    } catch (_) {}
  }

  Future<void> speak(String text) async {
    try {
      if (!_isInitialized) {
        await _setupTts();
      }

      await _tts.stop();
      await Future.delayed(const Duration(milliseconds: 300));
      
      var result = await _tts.speak(text);
      
      if (result != 1 && state.status == AppState.reading) {
        // If it fails to speak, we shouldn't block the user from the quiz
        await Future.delayed(const Duration(seconds: 1));
        if (mounted && state.status == AppState.reading) {
          state = state.copyWith(status: AppState.quiz);
        }
      }
    } catch (_) {
      if (mounted && state.status == AppState.reading) {
        state = state.copyWith(status: AppState.quiz);
      }
    }
  }

  void startStory() async {
    await _tts.stop();
    
    state = state.copyWith(
      status: AppState.loading, 
      showConfetti: false, 
      isCorrect: null, // Reset to null
    );

    if (state.stories.isEmpty) {
      await _loadStories();
    }

    if (state.stories.isEmpty) {
      state = state.copyWith(status: AppState.error, errorMessage: "No stories found.");
      return;
    }
    
    final random = Random();
    final story = state.stories[random.nextInt(state.stories.length)];
    
    state = state.copyWith(status: AppState.reading, currentStory: story);
    
    await speak(story.storyText);
  }

  void checkAnswer(String selectedOption) async {
    if (state.currentStory == null) return;

    if (selectedOption == state.currentStory!.answer) {
      state = state.copyWith(isCorrect: true, showConfetti: true, status: AppState.success);
      await speak("YAY!! correct answer");
    } else {
      // Set to true then false to force a state change notification in the UI if it was already false
      state = state.copyWith(isCorrect: true); 
      state = state.copyWith(isCorrect: false);
      
      await speak("wrong answer");
      try {
        if (await Vibration.hasVibrator()) {
          await Vibration.vibrate();
        }
      } catch (_) {}
    }
  }

  void reset() {
    _tts.stop();
    state = state.copyWith(status: AppState.idle, showConfetti: false, isCorrect: false);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}

final storyProvider = StateNotifierProvider<StoryNotifier, StoryState>((ref) {
  return StoryNotifier();
});
