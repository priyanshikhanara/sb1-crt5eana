import 'package:flutter/material.dart';
import '../models/question.dart';

class QuestionProvider extends ChangeNotifier {
  List<Question> _questions = [];
  List<Question> _filteredQuestions = [];
  List<Question> _selectedQuestions = [];
  bool _isLoading = false;
  String? _error;

  List<Question> get questions => _questions;
  List<Question> get filteredQuestions => _filteredQuestions;
  List<Question> get selectedQuestions => _selectedQuestions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Mock data for demonstration
  final List<Question> _mockQuestions = [
    Question(
      id: 'q1',
      questionText: 'What is the value of π (pi)?',
      type: QuestionType.mcq,
      difficulty: QuestionDifficulty.easy,
      source: QuestionSource.ncert,
      subjectId: 'math',
      chapterId: 'chapter1',
      topicId: 'geometry',
      options: ['3.14', '3.141', '3.1415', '3.14159'],
      correctAnswer: 0,
      answer: '3.14',
      marks: 1,
      createdBy: '1',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Question(
      id: 'q2',
      questionText: 'Solve the quadratic equation: x² + 5x + 6 = 0',
      type: QuestionType.shortAnswer,
      difficulty: QuestionDifficulty.medium,
      source: QuestionSource.pyq,
      subjectId: 'math',
      chapterId: 'chapter2',
      topicId: 'algebra',
      answer: 'x = -2 or x = -3',
      marks: 3,
      createdBy: '1',
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
    Question(
      id: 'q3',
      questionText: 'Explain the process of photosynthesis in detail.',
      type: QuestionType.longAnswer,
      difficulty: QuestionDifficulty.hard,
      source: QuestionSource.important,
      subjectId: 'science',
      chapterId: 'chapter1',
      topicId: 'biology',
      answer: 'Photosynthesis is the process by which plants convert light energy into chemical energy...',
      marks: 5,
      createdBy: '1',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Question(
      id: 'q4',
      questionText: 'The chemical formula for water is:',
      type: QuestionType.mcq,
      difficulty: QuestionDifficulty.easy,
      source: QuestionSource.ncert,
      subjectId: 'science',
      chapterId: 'chapter1',
      topicId: 'chemistry',
      options: ['H2O', 'CO2', 'O2', 'N2'],
      correctAnswer: 0,
      answer: 'H2O',
      marks: 1,
      createdBy: '1',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  Future<void> loadQuestions() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      _questions = List.from(_mockQuestions);
      _filteredQuestions = List.from(_questions);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load questions: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  void filterQuestions({
    String? subjectId,
    String? chapterId,
    QuestionType? type,
    QuestionDifficulty? difficulty,
    QuestionSource? source,
    String? searchQuery,
  }) {
    _filteredQuestions = _questions.where((question) {
      bool matches = true;

      if (subjectId != null && question.subjectId != subjectId) {
        matches = false;
      }

      if (chapterId != null && question.chapterId != chapterId) {
        matches = false;
      }

      if (type != null && question.type != type) {
        matches = false;
      }

      if (difficulty != null && question.difficulty != difficulty) {
        matches = false;
      }

      if (source != null && question.source != source) {
        matches = false;
      }

      if (searchQuery != null && searchQuery.isNotEmpty) {
        final query = searchQuery.toLowerCase();
        final questionText = question.questionText.toLowerCase();
        final answer = question.answer.toLowerCase();
        
        if (!questionText.contains(query) && !answer.contains(query)) {
          matches = false;
        }
      }

      return matches;
    }).toList();

    notifyListeners();
  }

  void selectQuestion(Question question) {
    if (!_selectedQuestions.contains(question)) {
      _selectedQuestions.add(question);
      notifyListeners();
    }
  }

  void deselectQuestion(Question question) {
    _selectedQuestions.remove(question);
    notifyListeners();
  }

  void selectAllQuestions() {
    _selectedQuestions = List.from(_filteredQuestions);
    notifyListeners();
  }

  void deselectAllQuestions() {
    _selectedQuestions.clear();
    notifyListeners();
  }

  void toggleQuestionSelection(Question question) {
    if (_selectedQuestions.contains(question)) {
      deselectQuestion(question);
    } else {
      selectQuestion(question);
    }
  }

  Future<void> createQuestion(Question question) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      final newQuestion = question.copyWith(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        createdAt: DateTime.now(),
      );
      
      _questions.add(newQuestion);
      _filteredQuestions.add(newQuestion);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to create question: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateQuestion(Question question) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      final index = _questions.indexWhere((q) => q.id == question.id);
      if (index != -1) {
        _questions[index] = question.copyWith(updatedAt: DateTime.now());
        
        // Update filtered questions
        final filteredIndex = _filteredQuestions.indexWhere((q) => q.id == question.id);
        if (filteredIndex != -1) {
          _filteredQuestions[filteredIndex] = _questions[index];
        }
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update question: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteQuestion(String questionId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      _questions.removeWhere((question) => question.id == questionId);
      _filteredQuestions.removeWhere((question) => question.id == questionId);
      _selectedQuestions.removeWhere((question) => question.id == questionId);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete question: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Question> getQuestionsBySubject(String subjectId) {
    return _questions.where((question) => question.subjectId == subjectId).toList();
  }

  List<Question> getQuestionsByChapter(String chapterId) {
    return _questions.where((question) => question.chapterId == chapterId).toList();
  }

  List<Question> getQuestionsByType(QuestionType type) {
    return _questions.where((question) => question.type == type).toList();
  }

  List<Question> getQuestionsByDifficulty(QuestionDifficulty difficulty) {
    return _questions.where((question) => question.difficulty == difficulty).toList();
  }

  List<Question> getQuestionsBySource(QuestionSource source) {
    return _questions.where((question) => question.source == source).toList();
  }

  int getTotalMarks() {
    return _selectedQuestions.fold(0, (sum, question) => sum + question.marks);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void clearSelection() {
    _selectedQuestions.clear();
    notifyListeners();
  }

  void shuffleQuestions() {
    _selectedQuestions.shuffle();
    notifyListeners();
  }
}