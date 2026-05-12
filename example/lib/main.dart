// ignore_for_file: public_member_api_docs

// ignore: unused_import
import 'package:ai_companion/ai_companion.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ExampleApp());
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ai_companion example',
      home: Scaffold(
        appBar: AppBar(title: const Text('ai_companion example')),
        body: const Center(child: Text('ai_companion example')),
      ),
    );
  }
}
