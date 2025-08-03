import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../utils/theme.dart';

class ChapterSelectionScreen extends StatefulWidget {
  const ChapterSelectionScreen({super.key});

  @override
  State<ChapterSelectionScreen> createState() => _ChapterSelectionScreenState();
}

class _ChapterSelectionScreenState extends State<ChapterSelectionScreen> {
  final Set<String> selectedChapters = {};

  final List<ChapterOption> chapters = [
    ChapterOption(
      id: 'chapter1',
      name: 'Chapter 1: Introduction',
      description: 'Basic concepts and fundamentals',
      questionCount: 45,
      color: AppTheme.primaryColor,
    ),
    ChapterOption(
      id: 'chapter2',
      name: 'Chapter 2: Advanced Concepts',
      description: 'Complex topics and applications',
      questionCount: 38,
      color: AppTheme.secondaryColor,
    ),
    ChapterOption(
      id: 'chapter3',
      name: 'Chapter 3: Practical Applications',
      description: 'Real-world examples and problems',
      questionCount: 52,
      color: AppTheme.accentColor,
    ),
    ChapterOption(
      id: 'chapter4',
      name: 'Chapter 4: Problem Solving',
      description: 'Analytical and critical thinking',
      questionCount: 41,
      color: AppTheme.successColor,
    ),
    ChapterOption(
      id: 'chapter5',
      name: 'Chapter 5: Advanced Topics',
      description: 'Specialized and advanced content',
      questionCount: 35,
      color: AppTheme.warningColor,
    ),
    ChapterOption(
      id: 'chapter6',
      name: 'Chapter 6: Review and Practice',
      description: 'Comprehensive review materials',
      questionCount: 48,
      color: AppTheme.errorColor,
    ),
    ChapterOption(
      id: 'chapter7',
      name: 'Chapter 7: Experimental Methods',
      description: 'Laboratory and experimental work',
      questionCount: 29,
      color: AppTheme.primaryColor,
    ),
    ChapterOption(
      id: 'chapter8',
      name: 'Chapter 8: Final Assessment',
      description: 'End-of-term evaluation',
      questionCount: 56,
      color: AppTheme.secondaryColor,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Chapters'),
        elevation: 0,
        actions: [
          TextButton(
            onPressed: selectedChapters.isNotEmpty
                ? () {
                    // Select all chapters
                    setState(() {
                      selectedChapters.clear();
                      selectedChapters.addAll(chapters.map((c) => c.id));
                    });
                  }
                : null,
            child: const Text('Select All'),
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
                  Icons.book_outlined,
                  size: 48,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose Chapters',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select one or more chapters for your paper',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
                  ),
                  child: Text(
                    '${selectedChapters.length} chapter${selectedChapters.length != 1 ? 's' : ''} selected',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Chapters List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: chapters.length,
              itemBuilder: (context, index) {
                final chapter = chapters[index];
                final isSelected = selectedChapters.contains(chapter.id);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: isSelected ? 4 : 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: isSelected
                        ? BorderSide(color: chapter.color, width: 2)
                        : BorderSide.none,
                  ),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          selectedChapters.remove(chapter.id);
                        } else {
                          selectedChapters.add(chapter.id);
                        }
                      });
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
                              color: isSelected ? chapter.color : Colors.transparent,
                              border: Border.all(
                                color: isSelected ? chapter.color : AppTheme.borderColor,
                                width: 2,
                              ),
                            ),
                            child: isSelected
                                ? Icon(
                                    Icons.check,
                                    size: 16,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 16),

                          // Chapter Icon
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: chapter.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.book,
                              size: 24,
                              color: chapter.color,
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Chapter Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  chapter.name,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: isSelected ? chapter.color : null,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  chapter.description,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppTheme.textSecondaryColor,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.quiz,
                                      size: 16,
                                      color: AppTheme.textSecondaryColor,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${chapter.questionCount} questions',
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: AppTheme.textSecondaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Arrow Icon
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: AppTheme.textSecondaryColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Continue Button
          Container(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedChapters.isNotEmpty
                    ? () {
                        // Navigate to next screen with selected chapters
                        context.go('/paper-generation/questions');
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Continue (${selectedChapters.length} selected)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChapterOption {
  final String id;
  final String name;
  final String description;
  final int questionCount;
  final Color color;

  ChapterOption({
    required this.id,
    required this.name,
    required this.description,
    required this.questionCount,
    required this.color,
  });
}