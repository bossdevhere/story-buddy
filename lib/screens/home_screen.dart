import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animate_do/animate_do.dart';
import '../providers/story_provider.dart';
import '../widgets/buddy_widget.dart';
import 'story_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFDE7), Color(0xFFF0F4C3)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 24.0),
            child: Column(
              children: [
                // Title at the top
                FadeInDown(
                  child: Column(
                    children: [
                      Text(
                        "Story Buddy",
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange[900],
                              letterSpacing: 1.2,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 4,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.orange[400],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Your magical reading companion",
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.orange[700],
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                    ],
                  ),
                ),
                
                const Spacer(),
                
                // Cat in the middle
                const BuddyWidget(),
                
                const Spacer(),
                
                // Button at the bottom
                ZoomIn(
                  child: Container(
                    width: double.infinity,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ref.read(storyProvider.notifier).startStory();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const StoryScreen()),
                        );
                      },
                      icon: const Icon(Icons.menu_book_rounded, size: 28),
                      label: const Text(
                        "Read Me A Story",
                        style: TextStyle(fontSize: 22, letterSpacing: 0.5),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange[600],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(35),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
