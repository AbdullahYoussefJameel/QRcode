import 'package:flutter/material.dart';
import 'package:barcode/pages/generate_code.dart';
import 'package:barcode/pages/scane_code.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "generate",
      routes: {
        "generate": (context) => const Generate(),
        "scan": (context) => const Scane(),
      },
    );
  }
}
