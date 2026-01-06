import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnimatedHeader extends StatelessWidget {
  final AnimationController controller;

  const AnimatedHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFFFB800).withOpacity(0.15),
            const Color(0xFFFF3B5C).withOpacity(0.1),
            const Color(0xFF0A0E17),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Animated circles background
          ...List.generate(5, (index) {
            return AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                final animation = Tween<double>(
                  begin: 0,
                  end: 2 * math.pi,
                ).animate(CurvedAnimation(
                  parent: controller,
                  curve: Interval(
                    index * 0.1,
                    1.0,
                    curve: Curves.easeInOut,
                  ),
                ));

                return Positioned(
                  left: 50.0 + index * 70,
                  top: 80 + math.sin(animation.value) * 20,
                  child: Opacity(
                    opacity: 0.1,
                    child: Container(
                      width: 60 + index * 10,
                      height: 60 + index * 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFFFB800),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }),

          // Title
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: controller,
                  child: const Text(
                    '🎬 CINEMATIC',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 8,
                      color: Color(0xFFFFB800),
                      shadows: [
                        Shadow(
                          color: Color(0xFFFF3B5C),
                          offset: Offset(3, 3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.5),
                    end: Offset.zero,
                  ).animate(controller),
                  child: const Text(
                    'Discover Your Next Favorite Film',
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 2,
                      color: Color(0xFF9BA3B4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}