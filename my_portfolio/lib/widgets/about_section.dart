import 'package:flutter/material.dart';
import 'package:my_portfolio/models/portfolio.dart';
import 'package:my_portfolio/widgets/section_title.dart';
import 'package:my_portfolio/widgets/responsive_layout.dart';

class AboutSection extends StatefulWidget {
  final Portfolio portfolio;

  const AboutSection({super.key, required this.portfolio});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.95, end: 1.05).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget profileImage = ScaleTransition(
      scale: _animation,
      child: CircleAvatar(
        radius: ResponsiveLayout.isMobile(context) ? 80 : 100,
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: CircleAvatar(
          radius: ResponsiveLayout.isMobile(context) ? 75 : 95,
          backgroundImage: const AssetImage(
              'assets/images/profile_image.png'), // Placeholder image
        ),
      ),
    );

    Widget aboutContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.portfolio.name,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          widget.portfolio.headline,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 20),
        SectionTitle(title: 'About Me'),
        Text(
          widget.portfolio.summary,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: ResponsiveLayout.isDesktop(context) ||
              ResponsiveLayout.isTablet(context)
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(flex: 2, child: aboutContent),
                const SizedBox(width: 40),
                Flexible(flex: 1, child: Center(child: profileImage)),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: profileImage),
                const SizedBox(height: 20),
                aboutContent,
              ],
            ),
    );
  }
}
