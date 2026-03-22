import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : size.width * 0.1,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'About Me',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: isMobile ? 32 : 40,
                    ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  height: 1,
                  color: Theme.of(context).primaryColor.withOpacity(0.3),
                ),
              ),
            ],
          ).animate().fade(duration: 600.ms).slideX(begin: -0.1),
          const SizedBox(height: 40),
          Text(
            "Hello! My name is Gamal, and I enjoy creating things that live on the internet and mobile devices. My interest in app development started back when I built my first Android app, and it evolved into a deep passion for Flutter, allowing me to build beautiful natively compiled applications for mobile, web, and desktop from a single codebase.\n\nI am dedicated to continuous learning and staying updated with the latest tools and best practices in the Flutter ecosystem. Whether it's integrating complex Firebase architectures or designing smooth UI animations, I strive for excellence in every line of code.",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: isMobile ? 16 : 18,
                  height: 1.6,
                ),
          ).animate(delay: 200.ms).fade(duration: 600.ms).slideY(begin: 0.1),
        ],
      ),
    );
  }
}
