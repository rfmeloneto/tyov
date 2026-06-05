import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thousand_year_vampire/core/theme/app_theme.dart';
import 'package:thousand_year_vampire/presentation/providers/game_provider.dart';
import 'package:thousand_year_vampire/presentation/screens/home_screen.dart';

class VampireApp extends StatelessWidget {
  const VampireApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameProvider(),
      child: MaterialApp(
        title: 'Thousand Year Old Vampire',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const HomeScreen(),
      ),
    );
  }
}
