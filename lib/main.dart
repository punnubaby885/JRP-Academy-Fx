import 'package:flutter/material.dart';
import 'screens/dashboard.dart';

void main() {
  runApp(const JRPApp());
}

class JRPApp extends StatelessWidget {
  const JRPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JRP Academy FX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        primaryColor: Colors.amber,
      ),
      home: const Dashboard(),
    );
  }
}
