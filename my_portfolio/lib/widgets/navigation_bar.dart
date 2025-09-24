import 'package:flutter/material.dart';
import 'package:my_portfolio/widgets/responsive_layout.dart';

class CustomNavigationBar extends StatelessWidget {
  final Function(int) scrollToSection;
  final List<String> sectionTitles;

  const CustomNavigationBar({
    super.key,
    required this.scrollToSection,
    required this.sectionTitles,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Portfolio'),
      centerTitle: false,
      leading: ResponsiveLayout.isMobile(context)
          ? Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            )
          : null,
      actions: ResponsiveLayout.isMobile(context)
          ? null // No actions for mobile, will use Drawer
          : _buildDesktopActions(context),
    );
  }

  List<Widget> _buildDesktopActions(BuildContext context) {
    final List<Widget> actions = [];
    for (int i = 0; i < sectionTitles.length; i++) {
      actions.add(
        TextButton(
          onPressed: () => scrollToSection(i),
          child: Text(sectionTitles[i],
              style: Theme.of(context).textTheme.labelLarge),
        ),
      );
    }
    actions.add(const SizedBox(width: 20));
    return actions;
  }
}
