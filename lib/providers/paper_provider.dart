import 'package:flutter/material.dart';
import '../models/paper.dart';
import '../models/question.dart';

class PaperProvider extends ChangeNotifier {
  List<Paper> _papers = [];
  Paper? _currentPaper;
  bool _isLoading = false;
  String? _error;

  List<Paper> get papers => _papers;
  Paper? get currentPaper => _currentPaper;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Mock data for demonstration
  final List<Paper> _mockPapers = [
    Paper(
      id: '1',
      title: 'Unit Test - Mathematics',
      description: 'Unit test for Chapter 1',
      type: PaperType.unitTest,
      classId: '10',
      subjectId: 'math',
      chapterIds: ['chapter1'],
      questionIds: ['q1', 'q2', 'q3'],
      status: PaperStatus.published,
      createdBy: '1',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      totalQuestions: 25,
      totalMarks: 100,
      duration: 90,
    ),
    Paper(
      id: '2',
      title: 'Half Yearly - Science',
      description: 'Half yearly examination',
      type: PaperType.halfYearly,
      classId: '10',
      subjectId: 'science',
      chapterIds: ['chapter1', 'chapter2', 'chapter3'],
      questionIds: ['q4', 'q5', 'q6', 'q7'],
      status: PaperStatus.draft,
      createdBy: '1',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      totalQuestions: 50,
      totalMarks: 200,
      duration: 180,
    ),
  ];

  Future<void> loadPapers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      _papers = List.from(_mockPapers);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to load papers: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createPaper(Paper paper) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      final newPaper = paper.copyWith(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        createdAt: DateTime.now(),
      );
      
      _papers.add(newPaper);
      _currentPaper = newPaper;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to create paper: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updatePaper(Paper paper) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      final index = _papers.indexWhere((p) => p.id == paper.id);
      if (index != -1) {
        _papers[index] = paper.copyWith(updatedAt: DateTime.now());
        _currentPaper = _papers[index];
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update paper: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deletePaper(String paperId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      _papers.removeWhere((paper) => paper.id == paperId);
      if (_currentPaper?.id == paperId) {
        _currentPaper = null;
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete paper: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  void setCurrentPaper(Paper? paper) {
    _currentPaper = paper;
    notifyListeners();
  }

  Future<void> generatePDF(Paper paper) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate PDF generation delay
      await Future.delayed(const Duration(seconds: 3));
      
      // Update paper with PDF URL
      final updatedPaper = paper.copyWith(
        pdfUrl: 'generated_paper_${paper.id}.pdf',
        updatedAt: DateTime.now(),
      );
      
      await updatePaper(updatedPaper);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to generate PDF: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generateDOC(Paper paper) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate DOC generation delay
      await Future.delayed(const Duration(seconds: 2));
      
      // Update paper with DOC URL
      final updatedPaper = paper.copyWith(
        docUrl: 'generated_paper_${paper.id}.docx',
        updatedAt: DateTime.now(),
      );
      
      await updatePaper(updatedPaper);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to generate DOC: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Paper> getPapersByType(PaperType type) {
    return _papers.where((paper) => paper.type == type).toList();
  }

  List<Paper> getPapersByStatus(PaperStatus status) {
    return _papers.where((paper) => paper.status == status).toList();
  }

  List<Paper> getRecentPapers(int count) {
    final sortedPapers = List<Paper>.from(_papers)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sortedPapers.take(count).toList();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}