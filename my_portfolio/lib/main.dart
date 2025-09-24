import 'package:flutter/material.dart';
import 'package:my_portfolio/home_page.dart';
import 'package:my_portfolio/theme/app_theme.dart';
import 'package:provider/provider.dart'; // Import provider package
import 'package:my_portfolio/providers/portfolio_provider.dart'; // Import portfolio provider

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => PortfolioProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      theme: AppTheme.getTheme(context),
      home: Consumer<PortfolioProvider>(
        builder: (context, portfolioProvider, child) {
          if (portfolioProvider.isLoading) {
            return const Center(child: LinearProgressIndicator());
          } else if (portfolioProvider.error != null) {
            return Center(child: Text('Error: ${portfolioProvider.error}'));
          } else if (portfolioProvider.portfolio != null) {
            return HomePage(portfolio: portfolioProvider.portfolio!);
          } else {
            return const Center(child: Text('No data available.'));
          }
        },
      ),
    );
  }
}
