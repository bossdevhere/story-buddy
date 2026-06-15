import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class BuddyWidget extends StatefulWidget {
  final bool isHappy;
  final bool isReading;

  const BuddyWidget({super.key, this.isHappy = false, this.isReading = false});

  @override
  State<BuddyWidget> createState() => _BuddyWidgetState();
}

class _BuddyWidgetState extends State<BuddyWidget> {
  AnimationController? _controller;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_controller != null) {
          _controller!.forward(from: 0.0);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildAnimatedCharacter(),
          const SizedBox(height: 24),
          if (widget.isHappy)
            FadeInUp(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.green, width: 2),
                ),
                child: const Text(
                  "Great Job! 🐾",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAnimatedCharacter() {
    String imagePath = 'lib/datarequired/images/character.png';

    if (widget.isHappy) {
      imagePath = 'lib/datarequired/images/congratulations.png';
    } else if (widget.isReading) {
      imagePath = 'lib/datarequired/images/character_reading_book.png';
    }

    Widget character = Image.asset(
      imagePath,
      height: 300,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 300,
          width: 200,
          color: Colors.grey[200],
          child: const Icon(Icons.broken_image, size: 50),
        );
      },
    );

    // Character is static while reading as requested.
    // Pulse animation removed.

    return Bounce(
      controller: (controller) => _controller = controller,
      manualTrigger: true,
      child: character,
    );
  }
}
