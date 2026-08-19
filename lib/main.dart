import 'package:flutter/material.dart';
import 'package:wear_ap/config/config.dart';
import 'package:wear_ap/presentation/screens/watch_pairing_screen.dart';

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
      home: const WatchPairingScreen(),
    );
  }
}
