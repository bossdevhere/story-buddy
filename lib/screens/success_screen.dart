import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import 'package:confetti/confetti.dart';
import '../providers/story_provider.dart';
import '../widgets/buddy_widget.dart';
import 'story_screen.dart';

class SuccessScreen extends ConsumerStatefulWidget {
  const SuccessScreen({super.key});

  @override
  ConsumerState<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends ConsumerState<SuccessScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 5));
    _confettiController.play();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4C3),
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FadeInDown(
                      child: const BuddyWidget(isHappy: true),
                    ),
                    const SizedBox(height: 40),
                    FadeInUp(
                      child: Text(
                        "YAY!! Great Job!",
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: Colors.green[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    FadeInUp(
                      delay: const Duration(milliseconds: 300),
                      child: const Text(
                        "You answered correctly! 🌟",
                        style: TextStyle(fontSize: 20, color: Colors.blueGrey),
                      ),
                    ),
                    const SizedBox(height: 60),
                    ZoomIn(
                      delay: const Duration(milliseconds: 600),
                      child: SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ref.read(storyProvider.notifier).startStory();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const StoryScreen()),
                            );
                          },
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: const Text("Next Story", style: TextStyle(fontSize: 20)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange[600],
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    FadeIn(
                      delay: const Duration(milliseconds: 900),
                      child: TextButton(
                        onPressed: () {
                          ref.read(storyProvider.notifier).reset();
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        },
                        child: Text(
                          "Go Back Home",
                          style: TextStyle(color: Colors.orange[800], fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [Colors.green, Colors.blue, Colors.pink, Colors.orange, Colors.purple],
            ),
          ),
        ],
      ),
    );
  }
}
