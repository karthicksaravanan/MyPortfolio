import 'package:flutter/material.dart';
import 'package:my_portfolio/models/portfolio.dart';
import 'package:my_portfolio/widgets/experience_section.dart';
import 'package:my_portfolio/widgets/education_section.dart';
import 'package:my_portfolio/widgets/skills_section.dart';
import 'package:my_portfolio/widgets/projects_section.dart';
import 'package:my_portfolio/widgets/contact_section.dart';
import 'package:my_portfolio/widgets/responsive_layout.dart';
import 'package:my_portfolio/widgets/hero_section.dart';
import 'package:my_portfolio/widgets/navigation_bar.dart';
import 'package:my_portfolio/widgets/section_container.dart';

class HomePage extends StatefulWidget {
  final Portfolio portfolio;

  const HomePage({super.key, required this.portfolio});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ScrollController _scrollController;
  late List<String> _sectionTitles;
  late List<GlobalKey> _sectionKeys;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _sectionTitles = _getSectionTitles();
    _sectionKeys = List.generate(_sectionTitles.length, (index) => GlobalKey());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(int index) {
    final key = _sectionKeys[index];
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  List<String> _getSectionTitles() {
    return ['Home', 'Experience', 'Education', 'Skills', 'Projects', 'Contact'];
  }

  List<Widget> _buildSections() {
    final List<Widget> sections = [
      HeroSection(
          portfolio: widget.portfolio, scrollToContact: _scrollToSection),
      SectionContainer(
        child: ExperienceSection(experience: widget.portfolio.experience),
      ),
      SectionContainer(
        child: EducationSection(education: widget.portfolio.education),
      ),
      SectionContainer(
        child: SkillsSection(skills: widget.portfolio.skills),
      ),
      SectionContainer(
        child: ProjectsSection(projects: widget.portfolio.projects),
      ),
      SectionContainer(
        child: ContactSection(contactInfo: widget.portfolio.contactInfo),
      ),
    ];

    return sections;
  }

  @override
  Widget build(BuildContext context) {
    final sections = _buildSections();

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomNavigationBar(
          scrollToSection: _scrollToSection,
          sectionTitles: _sectionTitles,
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: List.generate(sections.length, (index) {
            return Container(
              key: _sectionKeys[index],
              child: sections[index],
            );
          }),
        ),
      ),
      drawer: ResponsiveLayout.isMobile(context)
          ? Drawer(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _sectionTitles.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return DrawerHeader(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      child: Text(
                        'Navigation',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary),
                      ),
                    );
                  }
                  final sectionIndex = index - 1;
                  return ListTile(
                    leading: const Icon(
                        Icons.folder_open), // Replace with appropriate icons
                    title: Text(_sectionTitles[sectionIndex]),
                    onTap: () {
                      _scrollToSection(sectionIndex);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            )
          : null,
    );
  }
}
