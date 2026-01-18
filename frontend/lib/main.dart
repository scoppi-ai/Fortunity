import 'package:flutter/material.dart';
import 'birthday_input_page.dart';

void main() {
  runApp(const FortunityApp());
}

class FortunityApp extends StatelessWidget {
  const FortunityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fortunity',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const BirthdayInputPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
