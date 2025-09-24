import 'package:flutter/material.dart';
import 'package:my_portfolio/models/portfolio.dart';
import 'package:my_portfolio/widgets/section_title.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  final ContactInfo contactInfo;

  const ContactSection({super.key, required this.contactInfo});

  Future<void> _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> _launchInNewTab(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          SectionTitle(title: 'Contact'),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: _buildContactItems(context),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildContactItems(BuildContext context) {
    return [
      _buildContactCard(
        context,
        icon: Icons.email,
        title: 'Email',
        subtitle: contactInfo.email,
        onTap: () => _launchURL('mailto:${contactInfo.email}'),
      ),
      _buildContactCard(
        context,
        icon: Icons.code,
        title: 'GitHub',
        subtitle: contactInfo.github.split('/').last,
        onTap: () => _launchInNewTab(contactInfo.github),
      ),
      _buildContactCard(
        context,
        icon: Icons.people,
        title: 'LinkedIn',
        subtitle: contactInfo.linkedin.split('/').last,
        onTap: () => _launchInNewTab(contactInfo.linkedin),
      ),
      if (contactInfo.mobile != null)
        _buildContactCard(
          context,
          icon: Icons.phone,
          title: 'Mobile',
          subtitle: contactInfo.mobile!,
          onTap: () => _launchURL('tel:${contactInfo.mobile}'),
        ),
    ];
  }

  Widget _buildContactCard(BuildContext context,
      {required IconData icon,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  color: Theme.of(context).colorScheme.primary, size: 35),
              const SizedBox(height: 8),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              Text(subtitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ),
    );
  }
}
