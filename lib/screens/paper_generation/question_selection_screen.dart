import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/question.dart';
import '../../providers/question_provider.dart';
import '../../utils/theme.dart';

class QuestionSelectionScreen extends StatefulWidget {
  const QuestionSelectionScreen({super.key});

  @override
  State<QuestionSelectionScreen> createState() => _QuestionSelectionScreenState();
}

class _QuestionSelectionScreenState extends State<QuestionSelectionScreen> {
  String selectedFilter = 'all';
  String selectedSource = 'all';
  String selectedDifficulty = 'all';
  String selectedType = 'all';
  String searchQuery = '';

  final List<FilterOption> filters = [
    FilterOption(id: 'all', name: 'All Questions', icon: Icons.all_inclusive),
    FilterOption(id: 'ncert', name: 'NCERT Books', icon: Icons.book),
    FilterOption(id: 'pyq', name: 'Previous Year Questions', icon: Icons.history),
    FilterOption(id: 'important', name: 'Important Questions', icon: Icons.star),
    FilterOption(id: 'questionBank', name: 'Question Bank', icon: Icons.library_books),
  ];

  final List<FilterOption> difficulties = [
    FilterOption(id: 'all', name: 'All Levels', icon: Icons.all_inclusive),
    FilterOption(id: 'easy', name: 'Easy', icon: Icons.sentiment_satisfied),
    FilterOption(id: 'medium', name: 'Medium', icon: Icons.sentiment_neutral),
    FilterOption(id: 'hard', name: 'Hard', icon: Icons.sentiment_dissatisfied),
  ];

  final List<FilterOption> types = [
    FilterOption(id: 'all', name: 'All Types', icon: Icons.all_inclusive),
    FilterOption(id: 'mcq', name: 'MCQ', icon: Icons.check_circle_outline),
    FilterOption(id: 'shortAnswer', name: 'Short Answer', icon: Icons.short_text),
    FilterOption(id: 'longAnswer', name: 'Long Answer', icon: Icons.subject),
    FilterOption(id: 'veryShortAnswer', name: 'Very Short Answer', icon: Icons.text_fields),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuestionProvider>().loadQuestions();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Questions'),
        elevation: 0,
        actions: [
          Consumer<QuestionProvider>(
            builder: (context, questionProvider, child) {
              return TextButton(
                onPressed: questionProvider.selectedQuestions.isNotEmpty
                    ? () {
                        // Navigate to next screen with selected questions
                        context.go('/paper-generation/editor');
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
                  Icons.quiz_outlined,
                  size: 48,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose Questions',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select questions from different sources and categories',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Filters Section
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                TextField(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                    _applyFilters();
                  },
                  decoration: InputDecoration(
                    hintText: 'Search questions...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Filter Chips
                Text(
                  'Filter by Source',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: filters.map((filter) {
                      final isSelected = selectedSource == filter.id;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          selected: isSelected,
                          label: Text(filter.name),
                          avatar: Icon(filter.icon, size: 16),
                          onSelected: (selected) {
                            setState(() {
                              selectedSource = filter.id;
                            });
                            _applyFilters();
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),

                // Difficulty and Type Filters
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Difficulty',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: selectedDifficulty,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                            ),
                            items: difficulties.map((difficulty) {
                              return DropdownMenuItem(
                                value: difficulty.id,
                                child: Text(difficulty.name),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedDifficulty = value!;
                              });
                              _applyFilters();
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Type',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: selectedType,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                            ),
                            items: types.map((type) {
                              return DropdownMenuItem(
                                value: type.id,
                                child: Text(type.name),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedType = value!;
                              });
                              _applyFilters();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Bulk Actions
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          context.read<QuestionProvider>().selectAllQuestions();
                        },
                        icon: const Icon(Icons.select_all),
                        label: const Text('Select All'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          context.read<QuestionProvider>().deselectAllQuestions();
                        },
                        icon: const Icon(Icons.clear_all),
                        label: const Text('Clear All'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Questions List
          Expanded(
            child: Consumer<QuestionProvider>(
              builder: (context, questionProvider, child) {
                if (questionProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                final questions = questionProvider.filteredQuestions;

                if (questions.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text('No questions found'),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: questions.length,
                  itemBuilder: (context, index) {
                    final question = questions[index];
                    final isSelected = questionProvider.selectedQuestions.contains(question);

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: isSelected ? 4 : 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: isSelected
                            ? BorderSide(color: AppTheme.primaryColor, width: 2)
                            : BorderSide.none,
                      ),
                      child: InkWell(
                        onTap: () {
                          questionProvider.toggleQuestionSelection(question);
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              // Selection Checkbox
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected ? AppTheme.primaryColor : Colors.transparent,
                                  border: Border.all(
                                    color: isSelected ? AppTheme.primaryColor : AppTheme.borderColor,
                                    width: 2,
                                  ),
                                ),
                                child: isSelected
                                    ? const Icon(
                                        Icons.check,
                                        size: 16,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 16),

                              // Question Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      question.questionText,
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        fontWeight: FontWeight.w500,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        _buildChip(
                                          _getSourceText(question.source),
                                          _getSourceColor(question.source),
                                        ),
                                        const SizedBox(width: 8),
                                        _buildChip(
                                          _getDifficultyText(question.difficulty),
                                          _getDifficultyColor(question.difficulty),
                                        ),
                                        const SizedBox(width: 8),
                                        _buildChip(
                                          '${question.marks} marks',
                                          AppTheme.successColor,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // Marks
                              Column(
                                children: [
                                  Text(
                                    '${question.marks}',
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.primaryColor,
                                    ),
                                  ),
                                  Text(
                                    'marks',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.textSecondaryColor,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _applyFilters() {
    final questionProvider = context.read<QuestionProvider>();
    
    QuestionSource? sourceFilter;
    QuestionDifficulty? difficultyFilter;
    QuestionType? typeFilter;

    if (selectedSource != 'all') {
      sourceFilter = QuestionSource.values.firstWhere(
        (e) => e.toString().split('.').last == selectedSource,
      );
    }

    if (selectedDifficulty != 'all') {
      difficultyFilter = QuestionDifficulty.values.firstWhere(
        (e) => e.toString().split('.').last == selectedDifficulty,
      );
    }

    if (selectedType != 'all') {
      typeFilter = QuestionType.values.firstWhere(
        (e) => e.toString().split('.').last == selectedType,
      );
    }

    questionProvider.filterQuestions(
      source: sourceFilter,
      difficulty: difficultyFilter,
      type: typeFilter,
      searchQuery: searchQuery.isNotEmpty ? searchQuery : null,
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
}

class FilterOption {
  final String id;
  final String name;
  final IconData icon;

  FilterOption({
    required this.id,
    required this.name,
    required this.icon,
  });
}