import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/question.dart';
import '../../utils/theme.dart';

class QuestionCard extends StatelessWidget {
  final Question question;

  const QuestionCard({
    super.key,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => context.go('/questions/${question.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      question.questionText,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 12),
                  _buildDifficultyChip(question.difficulty),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildTypeChip(question.type),
                  const SizedBox(width: 8),
                  _buildSourceChip(question.source),
                  const SizedBox(width: 8),
                  _buildMarksChip(question.marks),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: AppTheme.textSecondaryColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDate(question.createdAt),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  const Spacer(),
                  if (question.usageCount > 0)
                    Row(
                      children: [
                        Icon(
                          Icons.visibility,
                          size: 16,
                          color: AppTheme.textSecondaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${question.usageCount}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondaryColor,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyChip(QuestionDifficulty difficulty) {
    Color color;
    String text;

    switch (difficulty) {
      case QuestionDifficulty.easy:
        color = AppTheme.successColor;
        text = 'Easy';
        break;
      case QuestionDifficulty.medium:
        color = AppTheme.warningColor;
        text = 'Medium';
        break;
      case QuestionDifficulty.hard:
        color = AppTheme.errorColor;
        text = 'Hard';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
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

  Widget _buildTypeChip(QuestionType type) {
    String text;
    IconData icon;

    switch (type) {
      case QuestionType.mcq:
        text = 'MCQ';
        icon = Icons.check_circle_outline;
        break;
      case QuestionType.shortAnswer:
        text = 'Short';
        icon = Icons.short_text;
        break;
      case QuestionType.longAnswer:
        text = 'Long';
        icon = Icons.subject;
        break;
      case QuestionType.veryShortAnswer:
        text = 'VSA';
        icon = Icons.text_fields;
        break;
      case QuestionType.fillInTheBlanks:
        text = 'Fill';
        icon = Icons.space_bar;
        break;
      case QuestionType.trueFalse:
        text = 'T/F';
        icon = Icons.compare_arrows;
        break;
      case QuestionType.matchTheFollowing:
        text = 'Match';
        icon = Icons.compare;
        break;
      case QuestionType.numerical:
        text = 'Num';
        icon = Icons.functions;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppTheme.textSecondaryColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSourceChip(QuestionSource source) {
    String text;
    Color color;

    switch (source) {
      case QuestionSource.ncert:
        text = 'NCERT';
        color = AppTheme.primaryColor;
        break;
      case QuestionSource.pyq:
        text = 'PYQ';
        color = AppTheme.secondaryColor;
        break;
      case QuestionSource.important:
        text = 'Important';
        color = AppTheme.warningColor;
        break;
      case QuestionSource.questionBank:
        text = 'QB';
        color = AppTheme.accentColor;
        break;
      case QuestionSource.custom:
        text = 'Custom';
        color = AppTheme.textSecondaryColor;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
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

  Widget _buildMarksChip(int marks) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.successColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$marks marks',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppTheme.successColor,
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}