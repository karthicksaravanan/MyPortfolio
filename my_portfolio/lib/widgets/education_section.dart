import 'package:flutter/material.dart';
import 'package:my_portfolio/models/portfolio.dart';
import 'package:my_portfolio/widgets/custom_card.dart';
import 'package:my_portfolio/widgets/section_title.dart';

class EducationSection extends StatelessWidget {
  final List<Education> education;

  const EducationSection({super.key, required this.education});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SectionTitle(title: 'Education'),
          ...education.map((edu) => CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      edu.degree,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(edu.university,
                        style: Theme.of(context).textTheme.titleMedium),
                    Text(edu.dates,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontStyle: FontStyle.italic)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
