import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path_provider/path_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:epub_view/epub_view.dart';
import '../models/book.dart';
import 'package:path/path.dart' as p;

class LibraryService {
  static const String _booksKey = 'library_books';

  static Future<List<Book>> getBooks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? booksJson = prefs.getStringList(_booksKey);
    if (booksJson == null) return [];
    return booksJson.map((b) => Book.fromJson(jsonDecode(b))).toList();
  }

  static Future<void> saveBooks(List<Book> books) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> booksJson = books.map((b) => jsonEncode(b.toJson())).toList();
    await prefs.setStringList(_booksKey, booksJson);
  }

  static Future<Book?> pickAndAddBook() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['epub'],
    );

    if (result == null || result.files.single.path == null) return null;

    final file = File(result.files.single.path!);
    final appDir = await getApplicationDocumentsDirectory();
    final fileName = p.basename(file.path);
    final savedFile = await file.copy('${appDir.path}/$fileName');

    // Extract EPUB info
    final epubReader = EpubDocument.openFile(savedFile);
    final epubBook = await epubReader;

    final String title = epubBook.Title ?? fileName;
    final String author = epubBook.Author ?? 'Bilinmeyen Yazar';

    // Create a stable ID based on title and author for cross-device sync
    final String bookId = '${title}_$author'.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_').toLowerCase();

    final book = Book(
      id: bookId,
      title: title,
      author: author,
      filePath: savedFile.path,
      lastRead: DateTime.now(),
    );

    final books = await getBooks();
    books.add(book);
    await saveBooks(books);

    return book;
  }

  static Future<void> updateProgress(String bookId, double progress) async {
    final books = await getBooks();
    final index = books.indexWhere((b) => b.id == bookId);
    if (index != -1) {
      books[index] = Book(
        id: books[index].id,
        title: books[index].title,
        author: books[index].author,
        filePath: books[index].filePath,
        progress: progress,
        lastRead: DateTime.now(),
      );
      await saveBooks(books);
    }
  }
}
