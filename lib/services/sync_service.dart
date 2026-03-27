import 'dart:convert';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/book.dart';
import 'library_service.dart';

class SyncService {
  static SupabaseClient get _client => Supabase.instance.client;

  static Future<void> syncProgress([Book? book]) async {
    Session? session;
    try {
      session = _client.auth.currentSession;
    } catch (_) {
      return;
    }
    if (session == null) return;
    if (session == null) return;

    final userId = session.user.id;

    if (book != null) {
      // Sync only the specified book
      await _client.from('books').upsert({
        'user_id': userId,
        'book_id': book.id,
        'title': book.title,
        'author': book.author,
        'progress': book.progress,
        'last_read': book.lastRead.toIso8601String(),
      }, onConflict: 'user_id, book_id');
    } else {
      // Sync all books
      final books = await LibraryService.getBooks();
      for (var b in books) {
        await _client.from('books').upsert({
          'user_id': userId,
          'book_id': b.id,
          'title': b.title,
          'author': b.author,
          'progress': b.progress,
          'last_read': b.lastRead.toIso8601String(),
        }, onConflict: 'user_id, book_id');
      }
    }
  }

  static Future<void> downloadProgress() async {
    Session? session;
    try {
      session = _client.auth.currentSession;
    } catch (_) {
      return;
    }
    if (session == null) return;

    final userId = session.user.id;
    final response = await _client
        .from('books')
        .select()
        .eq('user_id', userId);

    if (response != null) {
      final List<dynamic> data = response as List;
      final localBooks = await LibraryService.getBooks();

      for (var remoteBook in data) {
        final localIndex = localBooks.indexWhere((b) => b.id == remoteBook['book_id']);
        if (localIndex != -1) {
          final remoteLastRead = DateTime.parse(remoteBook['last_read']);
          if (remoteLastRead.isAfter(localBooks[localIndex].lastRead)) {
            // Update local progress
            localBooks[localIndex] = Book(
              id: localBooks[localIndex].id,
              title: localBooks[localIndex].title,
              author: localBooks[localIndex].author,
              filePath: localBooks[localIndex].filePath,
              progress: (remoteBook['progress'] as num).toDouble(),
              lastRead: remoteLastRead,
            );
          }
        } else {
          // New book from cloud, but we don't have the file yet.
          // Add it to library with empty filePath.
          localBooks.add(Book(
            id: remoteBook['book_id'],
            title: remoteBook['title'],
            author: remoteBook['author'] ?? 'Bilinmeyen Yazar',
            filePath: '', // File not present locally
            progress: (remoteBook['progress'] as num).toDouble(),
            lastRead: DateTime.parse(remoteBook['last_read']),
          ));
        }
      }
      await LibraryService.saveBooks(localBooks);
    }
  }
}
