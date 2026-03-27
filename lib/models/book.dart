class Book {
  final String id;
  final String title;
  final String author;
  final String filePath;
  final double progress; // percentage 0.0 to 1.0
  final DateTime lastRead;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.filePath,
    this.progress = 0.0,
    required this.lastRead,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
    'filePath': filePath,
    'progress': progress,
    'lastRead': lastRead.toIso8601String(),
  };

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    id: json['id'],
    title: json['title'],
    author: json['author'],
    filePath: json['filePath'],
    progress: (json['progress'] as num).toDouble(),
    lastRead: DateTime.parse(json['lastRead']),
  );
}
