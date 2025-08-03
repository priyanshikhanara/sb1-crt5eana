import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../utils/theme.dart';

class ClassSubjectSelectionScreen extends StatefulWidget {
  const ClassSubjectSelectionScreen({super.key});

  @override
  State<ClassSubjectSelectionScreen> createState() => _ClassSubjectSelectionScreenState();
}

class _ClassSubjectSelectionScreenState extends State<ClassSubjectSelectionScreen> {
  String? selectedClass;
  String? selectedSubject;

  final List<ClassOption> classes = [
    ClassOption(id: '6', name: 'Class 6', icon: Icons.school),
    ClassOption(id: '7', name: 'Class 7', icon: Icons.school),
    ClassOption(id: '8', name: 'Class 8', icon: Icons.school),
    ClassOption(id: '9', name: 'Class 9', icon: Icons.school),
    ClassOption(id: '10', name: 'Class 10', icon: Icons.school),
    ClassOption(id: '11', name: 'Class 11', icon: Icons.school),
    ClassOption(id: '12', name: 'Class 12', icon: Icons.school),
  ];

  final List<SubjectOption> subjects = [
    SubjectOption(
      id: 'math',
      name: 'Mathematics',
      icon: Icons.functions,
      color: AppTheme.primaryColor,
    ),
    SubjectOption(
      id: 'science',
      name: 'Science',
      icon: Icons.science,
      color: AppTheme.secondaryColor,
    ),
    SubjectOption(
      id: 'english',
      name: 'English',
      icon: Icons.language,
      color: AppTheme.accentColor,
    ),
    SubjectOption(
      id: 'hindi',
      name: 'Hindi',
      icon: Icons.translate,
      color: AppTheme.successColor,
    ),
    SubjectOption(
      id: 'social',
      name: 'Social Studies',
      icon: Icons.public,
      color: AppTheme.warningColor,
    ),
    SubjectOption(
      id: 'computer',
      name: 'Computer Science',
      icon: Icons.computer,
      color: AppTheme.errorColor,
    ),
    SubjectOption(
      id: 'physics',
      name: 'Physics',
      icon: Icons.science,
      color: AppTheme.primaryColor,
    ),
    SubjectOption(
      id: 'chemistry',
      name: 'Chemistry',
      icon: Icons.science,
      color: AppTheme.secondaryColor,
    ),
    SubjectOption(
      id: 'biology',
      name: 'Biology',
      icon: Icons.science,
      color: AppTheme.accentColor,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Class & Subject'),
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
                  Icons.school_outlined,
                  size: 48,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose Class & Subject',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select the class and subject for your paper',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Class Selection
                  Text(
                    'Select Class',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.2,
                    ),
                    itemCount: classes.length,
                    itemBuilder: (context, index) {
                      final classOption = classes[index];
                      final isSelected = selectedClass == classOption.id;

                      return Card(
                        elevation: isSelected ? 4 : 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: isSelected
                              ? BorderSide(color: AppTheme.primaryColor, width: 2)
                              : BorderSide.none,
                        ),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedClass = classOption.id;
                            });
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  classOption.icon,
                                  size: 24,
                                  color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondaryColor,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  classOption.name,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: isSelected ? AppTheme.primaryColor : null,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 32),

                  // Subject Selection
                  Text(
                    'Select Subject',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.5,
                    ),
                    itemCount: subjects.length,
                    itemBuilder: (context, index) {
                      final subjectOption = subjects[index];
                      final isSelected = selectedSubject == subjectOption.id;

                      return Card(
                        elevation: isSelected ? 4 : 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: isSelected
                              ? BorderSide(color: subjectOption.color, width: 2)
                              : BorderSide.none,
                        ),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              selectedSubject = subjectOption.id;
                            });
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: subjectOption.color.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    subjectOption.icon,
                                    size: 24,
                                    color: subjectOption.color,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    subjectOption.name,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: isSelected ? subjectOption.color : null,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // Continue Button
          Container(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (selectedClass != null && selectedSubject != null)
                    ? () {
                        // Navigate to next screen with selected class and subject
                        context.go('/paper-generation/chapters');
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

class ClassOption {
  final String id;
  final String name;
  final IconData icon;

  ClassOption({
    required this.id,
    required this.name,
    required this.icon,
  });
}

class SubjectOption {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  SubjectOption({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}