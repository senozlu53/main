import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/book.dart';
import '../services/library_service.dart';
import '../services/supabase_service.dart';
import '../services/sync_service.dart';
import 'reader_page.dart';
import 'settings_page.dart';
import 'login_page.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  List<Book> _books = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBooks();
    _checkConfigAndAuth();
  }

  Future<void> _checkConfigAndAuth() async {
    final configured = await SupabaseService.isConfigured();
    if (!configured) {
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SettingsPage()),
        ).then((_) => _loadBooks());
      }
    } else {
      await SyncService.downloadProgress();
      _loadBooks();
    }
  }

  Future<void> _loadBooks() async {
    final books = await LibraryService.getBooks();
    if (mounted) {
      setState(() {
        _books = books;
        _isLoading = false;
      });
    }
  }

  Future<void> _addBook() async {
    final book = await LibraryService.pickAndAddBook();
    if (book != null) {
      _loadBooks();
    }
  }

  @override
  Widget build(BuildContext context) {
    Session? session;
    try {
      session = Supabase.instance.client.auth.currentSession;
    } catch (_) {
      // Supabase not initialized yet
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kitaplığım'),
        actions: [
          if (session == null)
            IconButton(
              icon: const Icon(Icons.login),
              tooltip: 'Giriş Yap',
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
                _loadBooks();
              },
            )
          else
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Çıkış Yap',
              onPressed: () async {
                await Supabase.instance.client.auth.signOut();
                _loadBooks();
              },
            ),
          IconButton(
            icon: const Icon(Icons.sync),
            tooltip: 'Senkronize Et',
            onPressed: () async {
              await SyncService.syncProgress();
              await SyncService.downloadProgress();
              _loadBooks();
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Ayarlar',
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
              if (result == true) {
                _loadBooks();
              }
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _books.isEmpty
              ? const Center(child: Text('Kitaplığınız boş. + butonuna basarak kitap ekleyin.'))
              : GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: _books.length,
                  itemBuilder: (context, index) {
                    final book = _books[index];
                    return GestureDetector(
                      onTap: () async {
                        if (book.filePath.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Bu kitabın dosyası bu cihazda bulunamadı. Lütfen EPUB dosyasını ekleyin.')),
                          );
                          // Option to pick file for existing record
                          return;
                        }
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ReaderPage(book: book),
                          ),
                        ).then((_) => _loadBooks());
                      },
                      child: Column(
                        children: [
                          Expanded(
                            child: Card(
                              elevation: 4,
                              child: Container(
                                color: Colors.blueGrey[100],
                                child: Center(
                                  child: Icon(
                                    book.filePath.isEmpty ? Icons.cloud_off : Icons.book,
                                    size: 48,
                                    color: book.filePath.isEmpty ? Colors.grey : Colors.blueGrey,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            book.title,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            book.author,
                            maxLines: 1,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          LinearProgressIndicator(value: book.progress),
                        ],
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        tooltip: 'Kitap Ekle',
        child: const Icon(Icons.add),
      ),
    );
  }
}
