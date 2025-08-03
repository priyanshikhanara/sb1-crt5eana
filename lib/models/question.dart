enum QuestionType {
  mcq,
  shortAnswer,
  longAnswer,
  veryShortAnswer,
  fillInTheBlanks,
  trueFalse,
  matchTheFollowing,
  numerical,
}

enum QuestionDifficulty {
  easy,
  medium,
  hard,
}

enum QuestionSource {
  ncert,
  pyq,
  important,
  questionBank,
  custom,
}

class Question {
  final String id;
  final String questionText;
  final QuestionType type;
  final QuestionDifficulty difficulty;
  final QuestionSource source;
  final String subjectId;
  final String chapterId;
  final String topicId;
  final List<String> options; // For MCQ questions
  final int correctAnswer; // Index of correct option for MCQ
  final String answer; // For non-MCQ questions
  final String explanation;
  final int marks;
  final String createdBy;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final List<String> tags;
  final String? imageUrl;
  final bool isActive;
  final int usageCount;
  final double averageScore; // Average score when used in papers

  Question({
    required this.id,
    required this.questionText,
    required this.type,
    required this.difficulty,
    required this.source,
    required this.subjectId,
    required this.chapterId,
    required this.topicId,
    this.options = const [],
    this.correctAnswer = 0,
    required this.answer,
    this.explanation = '',
    this.marks = 1,
    required this.createdBy,
    required this.createdAt,
    this.updatedAt,
    this.tags = const [],
    this.imageUrl,
    this.isActive = true,
    this.usageCount = 0,
    this.averageScore = 0.0,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      questionText: json['questionText'],
      type: QuestionType.values.firstWhere(
        (e) => e.toString() == 'QuestionType.${json['type']}',
      ),
      difficulty: QuestionDifficulty.values.firstWhere(
        (e) => e.toString() == 'QuestionDifficulty.${json['difficulty']}',
      ),
      source: QuestionSource.values.firstWhere(
        (e) => e.toString() == 'QuestionSource.${json['source']}',
      ),
      subjectId: json['subjectId'],
      chapterId: json['chapterId'],
      topicId: json['topicId'],
      options: List<String>.from(json['options'] ?? []),
      correctAnswer: json['correctAnswer'] ?? 0,
      answer: json['answer'],
      explanation: json['explanation'] ?? '',
      marks: json['marks'] ?? 1,
      createdBy: json['createdBy'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      tags: List<String>.from(json['tags'] ?? []),
      imageUrl: json['imageUrl'],
      isActive: json['isActive'] ?? true,
      usageCount: json['usageCount'] ?? 0,
      averageScore: (json['averageScore'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'questionText': questionText,
      'type': type.toString().split('.').last,
      'difficulty': difficulty.toString().split('.').last,
      'source': source.toString().split('.').last,
      'subjectId': subjectId,
      'chapterId': chapterId,
      'topicId': topicId,
      'options': options,
      'correctAnswer': correctAnswer,
      'answer': answer,
      'explanation': explanation,
      'marks': marks,
      'createdBy': createdBy,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'tags': tags,
      'imageUrl': imageUrl,
      'isActive': isActive,
      'usageCount': usageCount,
      'averageScore': averageScore,
    };
  }

  Question copyWith({
    String? id,
    String? questionText,
    QuestionType? type,
    QuestionDifficulty? difficulty,
    QuestionSource? source,
    String? subjectId,
    String? chapterId,
    String? topicId,
    List<String>? options,
    int? correctAnswer,
    String? answer,
    String? explanation,
    int? marks,
    String? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? tags,
    String? imageUrl,
    bool? isActive,
    int? usageCount,
    double? averageScore,
  }) {
    return Question(
      id: id ?? this.id,
      questionText: questionText ?? this.questionText,
      type: type ?? this.type,
      difficulty: difficulty ?? this.difficulty,
      source: source ?? this.source,
      subjectId: subjectId ?? this.subjectId,
      chapterId: chapterId ?? this.chapterId,
      topicId: topicId ?? this.topicId,
      options: options ?? this.options,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      answer: answer ?? this.answer,
      explanation: explanation ?? this.explanation,
      marks: marks ?? this.marks,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      tags: tags ?? this.tags,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      usageCount: usageCount ?? this.usageCount,
      averageScore: averageScore ?? this.averageScore,
    );
  }
}