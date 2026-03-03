import 'package:flutter/material.dart';

import 'features/auth/presentation/login_screen.dart';

class IptvXtreamApp extends StatelessWidget {
  const IptvXtreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IPTV Xtream',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
