import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import '../providers/story_provider.dart';
import '../widgets/buddy_widget.dart';
import 'success_screen.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  AnimationController? _shakeController;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(storyProvider);
    
    // Listen for incorrect answers to trigger shake
    ref.listen(storyProvider, (previous, next) {
      if (next.status == AppState.quiz && next.isCorrect == false) {
        _shakeController?.forward(from: 0.0);
      }
    });

    // If answer is correct, navigate to success screen
    if (state.status == AppState.success) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const SuccessScreen()),
        );
      });
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4C3),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.orange),
          onPressed: () {
            ref.read(storyProvider.notifier).reset();
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const BuddyWidget(),
                  if (state.isCorrect == false)
                    FadeInDown(
                      duration: const Duration(milliseconds: 500),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: Text(
                          "Try Again",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.red[600],
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 30),
                  ShakeX(
                    controller: (controller) => _shakeController = controller,
                    manualTrigger: true,
                    duration: const Duration(milliseconds: 500),
                    child: Column(
                      children: [
                        if (state.status == AppState.quiz)
                          SlideInRight(
                            child: Text(
                              state.currentStory?.question ?? "",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[900],
                              ),
                            ),
                          ),
                        const SizedBox(height: 30),
                        if (state.currentStory != null)
                          ...state.currentStory!.options.map((option) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 15.0),
                              child: ZoomIn(
                                child: SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: Colors.blue[800],
                                      padding: const EdgeInsets.symmetric(vertical: 20),
                                      side: BorderSide(color: Colors.blue[200]!, width: 2),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                    onPressed: () => ref.read(storyProvider.notifier).checkAnswer(option),
                                    child: Text(
                                      option,
                                      style: const TextStyle(fontSize: 22),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
