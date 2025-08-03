import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/paper.dart';
import '../../utils/theme.dart';

class PaperTypeSelectionScreen extends StatefulWidget {
  const PaperTypeSelectionScreen({super.key});

  @override
  State<PaperTypeSelectionScreen> createState() => _PaperTypeSelectionScreenState();
}

class _PaperTypeSelectionScreenState extends State<PaperTypeSelectionScreen> {
  PaperType? selectedType;

  final List<PaperTypeOption> paperTypes = [
    PaperTypeOption(
      type: PaperType.unitTest,
      title: 'Unit Test',
      description: 'Test for a specific chapter or unit',
      icon: Icons.assignment,
      color: AppTheme.primaryColor,
    ),
    PaperTypeOption(
      type: PaperType.periodicTest,
      title: 'Periodic Test',
      description: 'Regular assessment during the term',
      icon: Icons.schedule,
      color: AppTheme.secondaryColor,
    ),
    PaperTypeOption(
      type: PaperType.mcqTest,
      title: 'MCQ Test',
      description: 'Multiple choice questions only',
      icon: Icons.check_circle_outline,
      color: AppTheme.accentColor,
    ),
    PaperTypeOption(
      type: PaperType.mixedTest,
      title: 'Mixed Test',
      description: 'Combination of different question types',
      icon: Icons.mix,
      color: AppTheme.successColor,
    ),
    PaperTypeOption(
      type: PaperType.halfYearly,
      title: 'Half Yearly',
      description: 'Mid-term examination',
      icon: Icons.calendar_today,
      color: AppTheme.warningColor,
    ),
    PaperTypeOption(
      type: PaperType.yearly,
      title: 'Yearly',
      description: 'Annual examination',
      icon: Icons.event,
      color: AppTheme.errorColor,
    ),
    PaperTypeOption(
      type: PaperType.preboard,
      title: 'Preboard',
      description: 'Practice for board examination',
      icon: Icons.school,
      color: AppTheme.primaryColor,
    ),
    PaperTypeOption(
      type: PaperType.mcqPaper,
      title: 'MCQ Paper',
      description: 'Objective type questions paper',
      icon: Icons.quiz,
      color: AppTheme.secondaryColor,
    ),
    PaperTypeOption(
      type: PaperType.randomQuestionPaper,
      title: 'Random Question Paper',
      description: 'Random selection of questions',
      icon: Icons.shuffle,
      color: AppTheme.accentColor,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Paper Type'),
        elevation: 0,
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
                  Icons.description_outlined,
                  size: 48,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose Paper Type',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select the type of paper you want to create',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Paper Types Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemCount: paperTypes.length,
                itemBuilder: (context, index) {
                  final option = paperTypes[index];
                  final isSelected = selectedType == option.type;

                  return Card(
                    elevation: isSelected ? 4 : 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: isSelected
                          ? BorderSide(color: option.color, width: 2)
                          : BorderSide.none,
                    ),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          selectedType = option.type;
                        });
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: option.color.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                option.icon,
                                size: 32,
                                color: option.color,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              option.title,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: isSelected ? option.color : null,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              option.description,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppTheme.textSecondaryColor,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Continue Button
          Container(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedType != null
                    ? () {
                        // Navigate to next screen with selected type
                        context.go('/paper-generation/class-subject');
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Continue',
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

class PaperTypeOption {
  final PaperType type;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  PaperTypeOption({
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}