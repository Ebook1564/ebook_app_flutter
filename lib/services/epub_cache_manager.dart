import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../models/book.dart';

class EpubCacheManager {
  static Future<String> getLocalFilePath(Book book) async {
     final dir = await getApplicationDocumentsDirectory();
    // dir.path is something like: /data/data/com.yourapp.package/app_flutter
    final path = '${dir.path}/epubs/${book.originalFileName}';
    print('📁 Local EPUB path: $path');
    return path;
  }

  static Future<bool> isEpubCached(Book book) async {
    final path = await getLocalFilePath(book);
    final file = File(path);
    return await file.exists();
  }

  static Future<File> ensureEpubCached(Book book) async {
    final path = await getLocalFilePath(book);
    final file = File(path);
    
    // Create epub directory if it doesn't exist
    final dir = file.parent;
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }

    if (await file.exists()) {
      return file;
    }

    // Download EPUB file
    final response = await http.get(Uri.parse(book.fileUrl!));
    await file.writeAsBytes(response.bodyBytes);
    return file;
  }

  static Future<void> clearEpubCache(Book book) async {
    final path = await getLocalFilePath(book);
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  static Future<void> clearAllEpubCache() async {
    final dir = await getApplicationDocumentsDirectory();
    final epubDir = Directory('${dir.path}/epubs');
    if (await epubDir.exists()) {
      await epubDir.delete(recursive: true);
    }
  }
}
