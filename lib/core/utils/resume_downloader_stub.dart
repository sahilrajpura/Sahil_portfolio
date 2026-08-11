import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';
import 'dart:io';

void downloadResume(BuildContext context) async {
  try {
    final byteData = await rootBundle.load('lib/assets/resume/resume.pdf');
    final bytes = byteData.buffer.asUint8List();

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/sahil_resume.pdf');
    
    await file.writeAsBytes(bytes, flush: true);
    await OpenFilex.open(file.path);
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error opening resume: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
