// ── Post model ──
class PostModel {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final String type; // 'link' | 'pdf' | 'prompt' | 'image'
  final String title;
  final String? description;
  final String? url;         // for links
  final String? fileUrl;     // for pdfs / images
  final int commentCount;
  final DateTime createdAt;

  const PostModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.type,
    required this.title,
    this.description,
    this.url,
    this.fileUrl,
    required this.commentCount,
    required this.createdAt,
  });

  factory PostModel.fromMap(String id, Map<String, dynamic> map) => PostModel(
    id: id,
    userId: map['userId'] ?? '',
    userName: map['userName'] ?? '',
    userAvatar: map['userAvatar'] ?? '',
    type: map['type'] ?? 'link',
    title: map['title'] ?? '',
    description: map['description'],
    url: map['url'],
    fileUrl: map['fileUrl'],
    commentCount: map['commentCount'] ?? 0,
    createdAt: (map['createdAt'] as dynamic).toDate(),
  );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'userName': userName,
    'userAvatar': userAvatar,
    'type': type,
    'title': title,
    'description': description,
    'url': url,
    'fileUrl': fileUrl,
    'commentCount': commentCount,
    'createdAt': createdAt,
  };
}

// ── Comment model ──
class CommentModel {
  final String id;
  final String userId;
  final String userName;
  final String userAvatar;
  final String text;
  final DateTime createdAt;

  const CommentModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatar,
    required this.text,
    required this.createdAt,
  });

  factory CommentModel.fromMap(String id, Map<String, dynamic> map) => CommentModel(
    id: id,
    userId: map['userId'] ?? '',
    userName: map['userName'] ?? '',
    userAvatar: map['userAvatar'] ?? '',
    text: map['text'] ?? '',
    createdAt: (map['createdAt'] as dynamic).toDate(),
  );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'userName': userName,
    'userAvatar': userAvatar,
    'text': text,
    'createdAt': createdAt,
  };
}

// ── Expense model ──
class ExpenseModel {
  final String id;
  final String userId;
  final double amount;
  final String category; // food, travel, college, shopping, misc
  final String note;
  final DateTime date;

  const ExpenseModel({
    required this.id,
    required this.userId,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
  });

  factory ExpenseModel.fromMap(String id, Map<String, dynamic> map) => ExpenseModel(
    id: id,
    userId: map['userId'] ?? '',
    amount: (map['amount'] as num).toDouble(),
    category: map['category'] ?? 'misc',
    note: map['note'] ?? '',
    date: (map['date'] as dynamic).toDate(),
  );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'amount': amount,
    'category': category,
    'note': note,
    'date': date,
  };
}

// ── Prompt model (personal vault) ──
class PromptModel {
  final String id;
  final String userId;
  final String title;
  final String content;
  final List<String> tags;
  final DateTime createdAt;

  const PromptModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.content,
    required this.tags,
    required this.createdAt,
  });

  factory PromptModel.fromMap(String id, Map<String, dynamic> map) => PromptModel(
    id: id,
    userId: map['userId'] ?? '',
    title: map['title'] ?? '',
    content: map['content'] ?? '',
    tags: List<String>.from(map['tags'] ?? []),
    createdAt: (map['createdAt'] as dynamic).toDate(),
  );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'title': title,
    'content': content,
    'tags': tags,
    'createdAt': createdAt,
  };
}

// ── Bookmark model (personal vault) ──
class BookmarkModel {
  final String id;
  final String userId;
  final String title;
  final String url;
  final String? description;
  final DateTime createdAt;

  const BookmarkModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.url,
    this.description,
    required this.createdAt,
  });

  factory BookmarkModel.fromMap(String id, Map<String, dynamic> map) => BookmarkModel(
    id: id,
    userId: map['userId'] ?? '',
    title: map['title'] ?? '',
    url: map['url'] ?? '',
    description: map['description'],
    createdAt: (map['createdAt'] as dynamic).toDate(),
  );

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'title': title,
    'url': url,
    'description': description,
    'createdAt': createdAt,
  };
}
