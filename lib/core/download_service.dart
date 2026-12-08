import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';

/// Saves downloaded lecture PDFs and opens the platform share/open sheet.
class DownloadService {
  const DownloadService();

  Future<String> save(Uint8List bytes, String fileName) async {
    final base = await getApplicationDocumentsDirectory();
    final directory = Directory(
      '${base.path}${Platform.pathSeparator}materials',
    );
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }

    final safeName = fileName.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    final file = File(
      '${directory.path}${Platform.pathSeparator}${safeName.isEmpty ? 'material.pdf' : safeName}',
    );
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  Future<void> share(Uint8List bytes, String fileName) {
    return Printing.sharePdf(bytes: bytes, filename: fileName);
  }
}
