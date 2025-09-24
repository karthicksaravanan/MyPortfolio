import 'package:flutter/material.dart';
import 'package:my_portfolio/models/portfolio.dart';
import 'package:my_portfolio/widgets/responsive_layout.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:html' as html;

class HeroSection extends StatefulWidget {
  final Portfolio portfolio;
  final Function(int) scrollToContact;

  const HeroSection({super.key, required this.portfolio, required this.scrollToContact});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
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

  Future<void> _downloadPortfolio() async {
    const url = 'assets/portfolio.pdf';
    if (kIsWeb) {
      html.AnchorElement anchorElement = html.AnchorElement(href: url);
      anchorElement.download = 'portfolio.pdf';
      anchorElement.click();
    } else {
      try {
        await launchUrl(Uri.parse(url));
      } catch (e) {
        throw 'Could not launch $url: $e';
      }
    }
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

    Widget heroContent = Column(
      crossAxisAlignment: ResponsiveLayout.isMobile(context)
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          'Hi, This is',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          widget.portfolio.name,
          textAlign: ResponsiveLayout.isMobile(context)
              ? TextAlign.center
              : TextAlign.start,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        SizedBox(height: ResponsiveLayout.isMobile(context) ? 5 : 10),
        Text(
          widget.portfolio.headline,
          textAlign: ResponsiveLayout.isMobile(context)
              ? TextAlign.center
              : TextAlign.start,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        SizedBox(height: ResponsiveLayout.isMobile(context) ? 10 : 20),
        Text(
          widget.portfolio.summary,
          textAlign: ResponsiveLayout.isMobile(context)
              ? TextAlign.center
              : TextAlign.start,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        SizedBox(height: ResponsiveLayout.isMobile(context) ? 20 : 40),
        Row(
          mainAxisAlignment: ResponsiveLayout.isMobile(context)
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
          children: [
            ElevatedButton(
              onPressed: () {
                widget.scrollToContact(5); // Index for Contact section
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'Get In Touch',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
              ),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              onPressed: _downloadPortfolio,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'My Portfolio',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.download,
                    color: Theme.of(context).colorScheme.onPrimary,
                    size: 16,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
      alignment: Alignment.center,
      child: ResponsiveLayout.isDesktop(context) ||
              ResponsiveLayout.isTablet(context)
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(flex: 2, child: heroContent),
                const SizedBox(width: 40),
                Flexible(flex: 1, child: profileImage),
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                profileImage,
                const SizedBox(height: 20),
                heroContent,
              ],
            ),
    );
  }
}
