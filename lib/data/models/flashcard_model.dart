import 'package:cloud_firestore/cloud_firestore.dart';

class FlashcardModel {
  final String id;
  final String question;
  final String answer;
  final String categoryId;
  final String categoryName;
  final String topic;
  final bool isFavorite;
  final String difficulty;
  final bool isRead;
  final int reviewCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// When the answer was last studied; null if never.
  final DateTime? lastReviewedAt;

  FlashcardModel({
    required this.id,
    required this.question,
    required this.answer,
    required this.categoryId,
    required this.categoryName,
    this.topic = '',
    required this.isFavorite,
    required this.difficulty,
    this.isRead = false,
    this.reviewCount = 0,
    required this.createdAt,
    required this.updatedAt,
    this.lastReviewedAt,
  });

  factory FlashcardModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FlashcardModel(
      id: doc.id,
      question: data['question'] ?? '',
      answer: data['answer'] ?? '',
      categoryId: data['categoryId'] ?? '',
      categoryName: data['categoryName'] ?? '',
      topic: data['topic'] ?? '',
      isFavorite: data['isFavorite'] ?? false,
      difficulty: data['difficulty'] ?? 'medium',
      isRead: data['isRead'] ?? (data['reviewCount'] != null && (data['reviewCount'] as num) > 0),
      reviewCount: (data['reviewCount'] as num?)?.toInt() ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      lastReviewedAt: (data['lastReviewedAt'] as Timestamp?)?.toDate(),
    );
  }

  String get learningLevel {
    if (!isRead) return 'New';
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return 'Mastered';
      case 'hard':
        return 'Hard';
      default:
        return 'Learning';
    }
  }

  FlashcardModel copyWith({
    String? id,
    String? question,
    String? answer,
    String? categoryId,
    String? categoryName,
    String? topic,
    bool? isFavorite,
    String? difficulty,
    bool? isRead,
    int? reviewCount,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastReviewedAt,
  }) {
    return FlashcardModel(
      id: id ?? this.id,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      topic: topic ?? this.topic,
      isFavorite: isFavorite ?? this.isFavorite,
      difficulty: difficulty ?? this.difficulty,
      isRead: isRead ?? this.isRead,
      reviewCount: reviewCount ?? this.reviewCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'question': question,
    'answer': answer,
    'categoryId': categoryId,
    'categoryName': categoryName,
    'topic': topic,
    'isFavorite': isFavorite,
    'difficulty': difficulty,
    'isRead': isRead,
    'reviewCount': reviewCount,
    'learningLevel': learningLevel,
    'createdAt': Timestamp.fromDate(createdAt),
    'updatedAt': Timestamp.fromDate(updatedAt),
    if (lastReviewedAt != null)
      'lastReviewedAt': Timestamp.fromDate(lastReviewedAt!),
  };
}
