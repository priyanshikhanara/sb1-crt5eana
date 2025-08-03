import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/paper_provider.dart';
import '../../providers/question_provider.dart';
import '../../providers/notification_provider.dart';
import '../../models/paper.dart';
import '../../models/question.dart';
import '../../utils/theme.dart';
import '../../widgets/dashboard/quick_action_card.dart';
import '../../widgets/dashboard/paper_card.dart';
import '../../widgets/dashboard/question_card.dart';
import '../../widgets/dashboard/notification_card.dart';
import '../../widgets/dashboard/stats_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PaperProvider>().loadPapers();
      context.read<QuestionProvider>().loadQuestions();
      context.read<NotificationProvider>().loadMockNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Dashboard',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () => context.go('/notifications'),
                icon: Stack(
                  children: [
                    const Icon(Icons.notifications_outlined, color: Colors.white),
                    Consumer<NotificationProvider>(
                      builder: (context, notificationProvider, child) {
                        final unreadCount = notificationProvider.unreadCount;
                        if (unreadCount > 0) {
                          return Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: AppTheme.errorColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 16,
                                minHeight: 16,
                              ),
                              child: Text(
                                unreadCount.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => context.go('/profile'),
                icon: const Icon(Icons.person_outline, color: Colors.white),
              ),
            ],
          ),

          // Dashboard Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome Section
                  Consumer<AuthProvider>(
                    builder: (context, authProvider, child) {
                      return Text(
                        'Welcome back, ${authProvider.currentUser?.name ?? 'User'}!',
                        style: Theme.of(context).textTheme.headlineSmall,
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create amazing papers and manage your question bank',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondaryColor,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Stats Cards
                  _buildStatsSection(),
                  const SizedBox(height: 24),

                  // Quick Actions
                  _buildQuickActionsSection(),
                  const SizedBox(height: 24),

                  // Recent Papers
                  _buildRecentPapersSection(),
                  const SizedBox(height: 24),

                  // Recent Questions
                  _buildRecentQuestionsSection(),
                  const SizedBox(height: 24),

                  // Notifications
                  _buildNotificationsSection(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return Consumer2<PaperProvider, QuestionProvider>(
      builder: (context, paperProvider, questionProvider, child) {
        return Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Total Papers',
                value: paperProvider.papers.length.toString(),
                icon: Icons.description,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatsCard(
                title: 'Total Questions',
                value: questionProvider.questions.length.toString(),
                icon: Icons.quiz,
                color: AppTheme.secondaryColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: StatsCard(
                title: 'Published',
                value: paperProvider.getPapersByStatus(PaperStatus.published).length.toString(),
                icon: Icons.published_with_changes,
                color: AppTheme.successColor,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildQuickActionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            QuickActionCard(
              title: 'Create Paper',
              subtitle: 'Generate new paper',
              icon: Icons.add_circle_outline,
              color: AppTheme.primaryColor,
              onTap: () => context.go('/paper-generation/type'),
            ),
            QuickActionCard(
              title: 'My Papers',
              subtitle: 'View your papers',
              icon: Icons.folder_outlined,
              color: AppTheme.secondaryColor,
              onTap: () => context.go('/papers'),
            ),
            QuickActionCard(
              title: 'Ready Made',
              subtitle: 'Use templates',
              icon: Icons.template_outlined,
              color: AppTheme.accentColor,
              onTap: () => context.go('/papers/templates'),
            ),
            QuickActionCard(
              title: 'Create Question',
              subtitle: 'Add new question',
              icon: Icons.quiz_outlined,
              color: AppTheme.successColor,
              onTap: () => context.go('/questions/create'),
            ),
            QuickActionCard(
              title: 'Browse Questions',
              subtitle: 'Search question bank',
              icon: Icons.search,
              color: AppTheme.warningColor,
              onTap: () => context.go('/questions/bank'),
            ),
            QuickActionCard(
              title: 'History',
              subtitle: 'View recent activity',
              icon: Icons.history,
              color: AppTheme.errorColor,
              onTap: () => context.go('/history'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRecentPapersSection() {
    return Consumer<PaperProvider>(
      builder: (context, paperProvider, child) {
        final recentPapers = paperProvider.getRecentPapers(3);
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Papers',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                TextButton(
                  onPressed: () => context.go('/papers'),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (recentPapers.isEmpty)
              const Center(
                child: Text('No papers created yet'),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recentPapers.length,
                itemBuilder: (context, index) {
                  return PaperCard(paper: recentPapers[index]);
                },
              ),
          ],
        );
      },
    );
  }

  Widget _buildRecentQuestionsSection() {
    return Consumer<QuestionProvider>(
      builder: (context, questionProvider, child) {
        final recentQuestions = questionProvider.questions.take(3).toList();
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Questions',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                TextButton(
                  onPressed: () => context.go('/questions/bank'),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (recentQuestions.isEmpty)
              const Center(
                child: Text('No questions added yet'),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recentQuestions.length,
                itemBuilder: (context, index) {
                  return QuestionCard(question: recentQuestions[index]);
                },
              ),
          ],
        );
      },
    );
  }

  Widget _buildNotificationsSection() {
    return Consumer<NotificationProvider>(
      builder: (context, notificationProvider, child) {
        final notifications = notificationProvider.getUnreadNotifications().take(3).toList();
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Notifications',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                TextButton(
                  onPressed: () => context.go('/notifications'),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (notifications.isEmpty)
              const Center(
                child: Text('No new notifications'),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  return NotificationCard(notification: notifications[index]);
                },
              ),
          ],
        );
      },
    );
  }
}