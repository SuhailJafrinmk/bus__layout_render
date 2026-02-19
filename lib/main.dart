import 'package:flutter/material.dart';
import 'presentation/screens/editor_screen.dart';

void main() {
  runApp(const BusLayoutApp());
}

class BusLayoutApp extends StatelessWidget {
  const BusLayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bus Layout Editor',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const EditorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
