import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/services.dart';

class Scane extends StatefulWidget {
  const Scane({super.key});

  @override
  State<Scane> createState() => _ScaneState();
}

class _ScaneState extends State<Scane> {
  bool dialogShown = false;

  bool isUrl(String text) {
    final uri = Uri.tryParse(text);
    return uri != null &&
        (uri.isScheme('http') || uri.isScheme('https') || text.contains('.'));
  }

  Future<void> openUrl(String text) async {
    String url = text.trim();

    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }

    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم نسخ الرابط')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan QR Code"),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code),
            onPressed: () {
              Navigator.pushReplacementNamed(context, "generate");
            },
          ),
        ],
      ),
      body: MobileScanner(
        controller: MobileScannerController(
          detectionSpeed: DetectionSpeed.normal,
          returnImage: true,
        ),
        onDetect: (BarcodeCapture capture) {
          if (dialogShown) return;

          final barcode = capture.barcodes.first;
          final Uint8List? image = capture.image;
          final String? value = barcode.rawValue;

          if (value != null && value.isNotEmpty) {
            dialogShown = true;

            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Scan Result"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SelectableText(value),
                    const SizedBox(height: 10),
                    if (image != null) Image.memory(image),
                  ],
                ),
                actions: [
                  if (isUrl(value))
                    TextButton(
                      onPressed: () {
                        openUrl(value);
                      },
                      child: const Text("open  link"),
                    ),
                  TextButton(
                    onPressed: () {
                      copyToClipboard(value);
                    },
                    child: const Text("copy"),
                  ),
                  TextButton(
                    onPressed: () {
                      dialogShown = false;
                      Navigator.pop(context);
                    },
                    child: const Text("close"),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
