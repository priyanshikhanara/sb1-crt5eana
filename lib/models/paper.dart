enum PaperType {
  unitTest,
  periodicTest,
  mcqTest,
  mixedTest,
  halfYearly,
  yearly,
  preboard,
  mcqPaper,
  randomQuestionPaper,
}

enum PaperStatus {
  draft,
  published,
  archived,
}

class Paper {
  final String id;
  final String title;
  final String description;
  final PaperType type;
  final String classId;
  final String subjectId;
  final List<String> chapterIds;
  final List<String> questionIds;
  final PaperStatus status;
  final String createdBy;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final Map<String, dynamic> settings;
  final String? logoUrl;
  final String? headerDetails;
  final int totalQuestions;
  final int totalMarks;
  final int duration; // in minutes
  final String? pdfUrl;
  final String? docUrl;

  Paper({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.classId,
    required this.subjectId,
    required this.chapterIds,
    required this.questionIds,
    required this.status,
    required this.createdBy,
    required this.createdAt,
    this.updatedAt,
    this.settings = const {},
    this.logoUrl,
    this.headerDetails,
    this.totalQuestions = 0,
    this.totalMarks = 0,
    this.duration = 0,
    this.pdfUrl,
    this.docUrl,
  });

  factory Paper.fromJson(Map<String, dynamic> json) {
    return Paper(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      type: PaperType.values.firstWhere(
        (e) => e.toString() == 'PaperType.${json['type']}',
      ),
      classId: json['classId'],
      subjectId: json['subjectId'],
      chapterIds: List<String>.from(json['chapterIds']),
      questionIds: List<String>.from(json['questionIds']),
      status: PaperStatus.values.firstWhere(
        (e) => e.toString() == 'PaperStatus.${json['status']}',
      ),
      createdBy: json['createdBy'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      settings: json['settings'] ?? {},
      logoUrl: json['logoUrl'],
      headerDetails: json['headerDetails'],
      totalQuestions: json['totalQuestions'] ?? 0,
      totalMarks: json['totalMarks'] ?? 0,
      duration: json['duration'] ?? 0,
      pdfUrl: json['pdfUrl'],
      docUrl: json['docUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.toString().split('.').last,
      'classId': classId,
      'subjectId': subjectId,
      'chapterIds': chapterIds,
      'questionIds': questionIds,
      'status': status.toString().split('.').last,
      'createdBy': createdBy,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'settings': settings,
      'logoUrl': logoUrl,
      'headerDetails': headerDetails,
      'totalQuestions': totalQuestions,
      'totalMarks': totalMarks,
      'duration': duration,
      'pdfUrl': pdfUrl,
      'docUrl': docUrl,
    };
  }

  Paper copyWith({
    String? id,
    String? title,
    String? description,
    PaperType? type,
    String? classId,
    String? subjectId,
    List<String>? chapterIds,
    List<String>? questionIds,
    PaperStatus? status,
    String? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? settings,
    String? logoUrl,
    String? headerDetails,
    int? totalQuestions,
    int? totalMarks,
    int? duration,
    String? pdfUrl,
    String? docUrl,
  }) {
    return Paper(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      classId: classId ?? this.classId,
      subjectId: subjectId ?? this.subjectId,
      chapterIds: chapterIds ?? this.chapterIds,
      questionIds: questionIds ?? this.questionIds,
      status: status ?? this.status,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      settings: settings ?? this.settings,
      logoUrl: logoUrl ?? this.logoUrl,
      headerDetails: headerDetails ?? this.headerDetails,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      totalMarks: totalMarks ?? this.totalMarks,
      duration: duration ?? this.duration,
      pdfUrl: pdfUrl ?? this.pdfUrl,
      docUrl: docUrl ?? this.docUrl,
    );
  }
}