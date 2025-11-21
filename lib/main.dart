import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const ProviderScope(child: RecycleHubApp()));
}

class RecycleHubApp extends StatelessWidget {
  const RecycleHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "RecycleHub",
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF2F6F3),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5DBB89)),
      ),
      home: const HomeOnePage(),
    );
  }
}
