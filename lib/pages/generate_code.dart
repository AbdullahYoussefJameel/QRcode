import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class Generate extends StatefulWidget {
  const Generate({super.key});

  @override
  State<Generate> createState() => _GenerateState();
}

class _GenerateState extends State<Generate> {
  String? qrdata;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generate Code"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, "scan");
            },
            icon: const Icon(Icons.qr_code_scanner),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: "Enter text to generate QR",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                setState(() {
                  qrdata = value.trim();
                });
              },
            ),

            if (qrdata != null && qrdata!.isNotEmpty)
              PrettyQrView.data(
                data: qrdata!,
              ),
          ],
        ),
      ),
    );
  }
}
