import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/crew_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SlopeTalkApp());
}

class SlopeTalkApp extends StatelessWidget {
  const SlopeTalkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CrewProvider(),
      child: MaterialApp(
        title: '슬로프톡',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
