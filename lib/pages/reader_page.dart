import 'dart:io';
import 'package:flutter/material.dart';
import 'package:epub_view/epub_view.dart';
import '../models/book.dart';
import '../services/library_service.dart';
import '../services/sync_service.dart';

class ReaderPage extends StatefulWidget {
  final Book book;

  const ReaderPage({super.key, required this.book});

  @override
  State<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends State<ReaderPage> {
  late EpubController _epubController;

  @override
  void initState() {
    super.initState();
    _epubController = EpubController(
      document: EpubDocument.openFile(File(widget.book.filePath)),
    );
  }

  @override
  void dispose() {
    _epubController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: EpubViewActualChapter(
          controller: _epubController,
          builder: (chapterValue) => Text(
            chapterValue?.chapter?.Title?.replaceAll('\n', '').trim() ??
                widget.book.title,
            textAlign: TextAlign.start,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Add font size, theme settings etc here
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: EpubViewTableOfContents(
          controller: _epubController,
        ),
      ),
      body: EpubView(
        controller: _epubController,
        onDocumentLoaded: (document) {
          // In a more advanced version, we would save and restore CFI
        },
        onChapterChanged: (chapterValue) {
          if (chapterValue != null) {
            // In epub_view 3.2.0, tableOfContents() returns List<EpubViewChapter>
            final chapters = _epubController.tableOfContents();
            final totalChapters = chapters.length;
            if (totalChapters > 0) {
              // EpubChapterViewValue has chapterNumber (1-based index)
              final chapterNumber = _epubController.currentValue?.chapterNumber ?? 1;
              final progress = chapterNumber / totalChapters;

              final updatedBook = Book(
                id: widget.book.id,
                title: widget.book.title,
                author: widget.book.author,
                filePath: widget.book.filePath,
                progress: progress,
                lastRead: DateTime.now(),
              );
              LibraryService.updateProgress(widget.book.id, progress);
              SyncService.syncProgress(updatedBook);
            }
          }
        },
      ),
    );
  }
}
