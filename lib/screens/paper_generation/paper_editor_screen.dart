import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/question.dart';
import '../../providers/question_provider.dart';
import '../../utils/theme.dart';

class PaperEditorScreen extends StatefulWidget {
  const PaperEditorScreen({super.key});

  @override
  State<PaperEditorScreen> createState() => _PaperEditorScreenState();
}

class _PaperEditorScreenState extends State<PaperEditorScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Paper'),
        elevation: 0,
        actions: [
          Consumer<QuestionProvider>(
            builder: (context, questionProvider, child) {
              return TextButton(
                onPressed: questionProvider.selectedQuestions.isNotEmpty
                    ? () {
                        // Navigate to header editor
                        context.go('/paper-generation/header');
                      }
                    : null,
                child: Text(
                  'Continue (${questionProvider.selectedQuestions.length})',
                  style: TextStyle(
                    color: questionProvider.selectedQuestions.isNotEmpty
                        ? Colors.white
                        : Colors.white.withOpacity(0.5),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryColor.withOpacity(0.1),
                  AppTheme.secondaryColor.withOpacity(0.1),
                ],
              ),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.edit_outlined,
                  size: 48,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(height: 16),
                Text(
                  'Edit Your Paper',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Review, edit, and organize your selected questions',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Action Buttons
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Shuffle questions
                      context.read<QuestionProvider>().shuffleQuestions();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Questions shuffled!')),
                      );
                    },
                    icon: const Icon(Icons.shuffle),
                    label: const Text('Shuffle'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Add more questions
                      context.go('/paper-generation/questions');
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add More'),
                  ),
                ),
              ],
            ),
          ),

          // Questions List
          Expanded(
            child: Consumer<QuestionProvider>(
              builder: (context, questionProvider, child) {
                final selectedQuestions = questionProvider.selectedQuestions;

                if (selectedQuestions.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.quiz_outlined, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text('No questions selected'),
                        SizedBox(height: 8),
                        Text('Go back and select some questions'),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: selectedQuestions.length,
                  itemBuilder: (context, index) {
                    final question = selectedQuestions[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Question Header
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Q${index + 1}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '${question.marks} marks',
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppTheme.successColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: () {
                                    // Remove question
                                    questionProvider.deselectQuestion(question);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Question removed')),
                                    );
                                  },
                                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                                  iconSize: 20,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // Question Text
                            Text(
                              question.questionText,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            // MCQ Options (if applicable)
                            if (question.type == QuestionType.mcq && question.options.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              ...question.options.asMap().entries.map((entry) {
                                final optionIndex = entry.key;
                                final option = entry.value;
                                final isCorrect = optionIndex == question.correctAnswer;

                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    children: [
                                      Text(
                                        '${String.fromCharCode(65 + optionIndex)}. ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: isCorrect ? AppTheme.successColor : null,
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          option,
                                          style: TextStyle(
                                            color: isCorrect ? AppTheme.successColor : null,
                                            fontWeight: isCorrect ? FontWeight.w600 : null,
                                          ),
                                        ),
                                      ),
                                      if (isCorrect)
                                        Icon(
                                          Icons.check_circle,
                                          size: 16,
                                          color: AppTheme.successColor,
                                        ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ],

                            const SizedBox(height: 12),

                            // Question Metadata
                            Row(
                              children: [
                                _buildChip(
                                  _getTypeText(question.type),
                                  _getTypeColor(question.type),
                                ),
                                const SizedBox(width: 8),
                                _buildChip(
                                  _getDifficultyText(question.difficulty),
                                  _getDifficultyColor(question.difficulty),
                                ),
                                const SizedBox(width: 8),
                                _buildChip(
                                  _getSourceText(question.source),
                                  _getSourceColor(question.source),
                                ),
                              ],
                            ),

                            // Drag Handle
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 40,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: AppTheme.borderColor,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Summary Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.backgroundColor,
              border: Border(
                top: BorderSide(color: AppTheme.borderColor),
              ),
            ),
            child: Consumer<QuestionProvider>(
              builder: (context, questionProvider, child) {
                final selectedQuestions = questionProvider.selectedQuestions;
                final totalMarks = questionProvider.getTotalMarks();
                final questionTypes = _getQuestionTypeBreakdown(selectedQuestions);

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Questions:',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${selectedQuestions.length}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Marks:',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '$totalMarks',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.successColor,
                          ),
                        ),
                      ],
                    ),
                    if (questionTypes.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        'Question Types:',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: questionTypes.entries.map((entry) {
                          return Chip(
                            label: Text('${entry.key}: ${entry.value}'),
                            backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                            labelStyle: TextStyle(
                              color: AppTheme.primaryColor,
                              fontSize: 12,
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }

  String _getTypeText(QuestionType type) {
    switch (type) {
      case QuestionType.mcq:
        return 'MCQ';
      case QuestionType.shortAnswer:
        return 'Short';
      case QuestionType.longAnswer:
        return 'Long';
      case QuestionType.veryShortAnswer:
        return 'VSA';
      case QuestionType.fillInTheBlanks:
        return 'Fill';
      case QuestionType.trueFalse:
        return 'T/F';
      case QuestionType.matchTheFollowing:
        return 'Match';
      case QuestionType.numerical:
        return 'Num';
    }
  }

  Color _getTypeColor(QuestionType type) {
    switch (type) {
      case QuestionType.mcq:
        return AppTheme.primaryColor;
      case QuestionType.shortAnswer:
        return AppTheme.secondaryColor;
      case QuestionType.longAnswer:
        return AppTheme.accentColor;
      case QuestionType.veryShortAnswer:
        return AppTheme.successColor;
      case QuestionType.fillInTheBlanks:
        return AppTheme.warningColor;
      case QuestionType.trueFalse:
        return AppTheme.errorColor;
      case QuestionType.matchTheFollowing:
        return AppTheme.primaryColor;
      case QuestionType.numerical:
        return AppTheme.secondaryColor;
    }
  }

  String _getDifficultyText(QuestionDifficulty difficulty) {
    switch (difficulty) {
      case QuestionDifficulty.easy:
        return 'Easy';
      case QuestionDifficulty.medium:
        return 'Medium';
      case QuestionDifficulty.hard:
        return 'Hard';
    }
  }

  Color _getDifficultyColor(QuestionDifficulty difficulty) {
    switch (difficulty) {
      case QuestionDifficulty.easy:
        return AppTheme.successColor;
      case QuestionDifficulty.medium:
        return AppTheme.warningColor;
      case QuestionDifficulty.hard:
        return AppTheme.errorColor;
    }
  }

  String _getSourceText(QuestionSource source) {
    switch (source) {
      case QuestionSource.ncert:
        return 'NCERT';
      case QuestionSource.pyq:
        return 'PYQ';
      case QuestionSource.important:
        return 'Important';
      case QuestionSource.questionBank:
        return 'QB';
      case QuestionSource.custom:
        return 'Custom';
    }
  }

  Color _getSourceColor(QuestionSource source) {
    switch (source) {
      case QuestionSource.ncert:
        return AppTheme.primaryColor;
      case QuestionSource.pyq:
        return AppTheme.secondaryColor;
      case QuestionSource.important:
        return AppTheme.warningColor;
      case QuestionSource.questionBank:
        return AppTheme.accentColor;
      case QuestionSource.custom:
        return AppTheme.textSecondaryColor;
    }
  }

  Map<String, int> _getQuestionTypeBreakdown(List<Question> questions) {
    final Map<String, int> breakdown = {};
    
    for (final question in questions) {
      final typeText = _getTypeText(question.type);
      breakdown[typeText] = (breakdown[typeText] ?? 0) + 1;
    }
    
    return breakdown;
  }
}