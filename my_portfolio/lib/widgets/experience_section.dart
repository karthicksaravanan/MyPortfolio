import 'package:flutter/material.dart';
import 'package:my_portfolio/models/portfolio.dart';
import 'package:my_portfolio/widgets/custom_card.dart';
import 'package:my_portfolio/widgets/section_title.dart';

class ExperienceSection extends StatelessWidget {
  final List<Experience> experience;

  const ExperienceSection({super.key, required this.experience});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Experience'),
          ...experience.map((exp) => CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      exp.jobTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(exp.company,
                        style: Theme.of(context).textTheme.titleMedium),
                    Text(exp.dates,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontStyle: FontStyle.italic)),
                    const SizedBox(height: 10),
                    Text(exp.description,
                        style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
