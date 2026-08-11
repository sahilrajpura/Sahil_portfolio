import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:html' as html;

void downloadResume(BuildContext context) async {
  try {
    // 1. Load the file from Flutter's asset bundle
    final ByteData data = await rootBundle.load('lib/assets/resume/resume.pdf');
    final List<int> bytes = data.buffer.asUint8List();

    // 2. Create a blob from the bytes
    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);

    // 3. Create an invisible anchor tag and click it to trigger download
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', 'Sahil_Resume.pdf')
      ..target = 'blank';
      
    anchor.click();

    // 4. Cleanup
    html.Url.revokeObjectUrl(url);
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Error loading resume: $e'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
