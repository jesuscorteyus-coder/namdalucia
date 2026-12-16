import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/plaza/screens/plaza_screen.dart';

class NamdaluciaApp extends StatelessWidget {
  const NamdaluciaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ñamdalucía',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const PlazaScreen(),
    );
  }
}
