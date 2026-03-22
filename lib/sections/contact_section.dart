import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({Key? key}) : super(key: key);

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri);
    } catch (e) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return Container(
      width: double.infinity,
      color: Theme.of(context).cardColor.withOpacity(0.5),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : size.width * 0.1,
        vertical: 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Get In Touch',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isMobile ? 36 : 48,
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ).animate().fade(duration: 600.ms).slideY(begin: 0.1),
          const SizedBox(height: 24),
          SizedBox(
            width: isMobile ? double.infinity : 600,
            child: Text(
              "I'm currently looking for new opportunities. Whether you have a question or just want to say hi, I'll try my best to get back to you!",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: isMobile ? 16 : 18,
                    height: 1.5,
                  ),
              textAlign: TextAlign.center,
            ),
          ).animate(delay: 200.ms).fade(duration: 600.ms).slideY(begin: 0.1),
          const SizedBox(height: 48),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              ContactButton(
                icon: FontAwesomeIcons.whatsapp,
                text: 'WhatsApp',
                onTap: () => _launchURL('https://wa.me/201065953330'),
              ),
              ContactButton(
                icon: FontAwesomeIcons.linkedinIn,
                text: 'LinkedIn',
                onTap: () => _launchURL('https://www.linkedin.com/in/gamal-osama-2ba89a358/'),
              ),
              ContactButton(
                icon: FontAwesomeIcons.github,
                text: 'GitHub',
                onTap: () => _launchURL('https://github.com/gamal8686'),
              ),
            ],
          ).animate(delay: 400.ms).fade(duration: 600.ms).slideY(begin: 0.1),
        ],
      ),
    );
  }
}

class ContactButton extends StatefulWidget {
  final dynamic icon;
  final String text;
  final VoidCallback onTap;

  const ContactButton({
    Key? key,
    required this.icon,
    required this.text,
    required this.onTap,
  }) : super(key: key);

  @override
  State<ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<ContactButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            color: isHovered ? Theme.of(context).primaryColor : Colors.transparent,
            border: Border.all(
              color: Theme.of(context).primaryColor,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: isHovered
                ? [
                    BoxShadow(
                      color: Theme.of(context).primaryColor.withOpacity(0.4),
                      offset: const Offset(0, 8),
                      blurRadius: 16,
                    )
                  ]
                : [],
          ),
          transform: isHovered ? (Matrix4.identity()..translate(0.0, -4.0)) : Matrix4.identity(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                widget.icon,
                color: isHovered ? Colors.white : Theme.of(context).primaryColor,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                widget.text,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: isHovered ? Colors.white : Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
