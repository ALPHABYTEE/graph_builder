// lib/main.dart
import 'package:flutter/material.dart';
import 'ui/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GraphBuilderApp());
}

class GraphBuilderApp extends StatelessWidget {
  const GraphBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF5B86E5),
      brightness: Brightness.light,
    );
    return MaterialApp(
      title: 'Graph Builder',
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        textTheme: Theme.of(context).textTheme.apply(
              bodyColor: const Color(0xFF1F2937),
              displayColor: const Color(0xFF111827),
            ),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}