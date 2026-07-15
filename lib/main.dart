import 'package:flutter/material.dart';
import 'package:wear_ap/config/config.dart';

import 'package:wear_ap/features/movies/movies.dart';
import 'package:wear_ap/features/shared/widgets/widgets.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: PageScafold(
        titleIcon: Icons.home,
        title: "Movies",
        titleColor: Colors.red,
        body: SafeScroll(child: MovieScreen()),
      ),
    );
  }
}
