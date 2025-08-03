import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/papers/create_paper_screen.dart';
import '../screens/papers/paper_details_screen.dart';
import '../screens/papers/paper_preview_screen.dart';
import '../screens/questions/create_question_screen.dart';
import '../screens/questions/question_bank_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/notifications/notifications_screen.dart';
import '../screens/paper_generation/paper_type_selection_screen.dart';
import '../screens/paper_generation/class_subject_selection_screen.dart';
import '../screens/paper_generation/chapter_selection_screen.dart';
import '../screens/paper_generation/question_selection_screen.dart';
import '../screens/paper_generation/paper_editor_screen.dart';
import '../screens/paper_generation/header_editor_screen.dart';
import '../screens/paper_generation/pdf_preview_screen.dart';
import '../providers/auth_provider.dart';
import 'package:provider/provider.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      
      // Check if user is authenticated
      if (!authProvider.isAuthenticated) {
        // If not authenticated and not on auth screens, redirect to login
        if (!state.matchedLocation.startsWith('/auth')) {
          return '/auth/login';
        }
      } else {
        // If authenticated and on auth screens, redirect to dashboard
        if (state.matchedLocation.startsWith('/auth')) {
          return '/dashboard';
        }
      }
      
      return null;
    },
    routes: [
      // Auth routes
      GoRoute(
        path: '/auth/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Main app routes
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      
      // Paper routes
      GoRoute(
        path: '/papers/create',
        builder: (context, state) => const CreatePaperScreen(),
      ),
      GoRoute(
        path: '/papers/:id',
        builder: (context, state) {
          final paperId = state.pathParameters['id']!;
          return PaperDetailsScreen(paperId: paperId);
        },
      ),
      GoRoute(
        path: '/papers/:id/preview',
        builder: (context, state) {
          final paperId = state.pathParameters['id']!;
          return PaperPreviewScreen(paperId: paperId);
        },
      ),
      
      // Question routes
      GoRoute(
        path: '/questions/create',
        builder: (context, state) => const CreateQuestionScreen(),
      ),
      GoRoute(
        path: '/questions/bank',
        builder: (context, state) => const QuestionBankScreen(),
      ),
      
      // Profile routes
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      
      // Notification routes
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      
      // Paper generation flow routes
      GoRoute(
        path: '/paper-generation/type',
        builder: (context, state) => const PaperTypeSelectionScreen(),
      ),
      GoRoute(
        path: '/paper-generation/class-subject',
        builder: (context, state) => const ClassSubjectSelectionScreen(),
      ),
      GoRoute(
        path: '/paper-generation/chapters',
        builder: (context, state) => const ChapterSelectionScreen(),
      ),
      GoRoute(
        path: '/paper-generation/questions',
        builder: (context, state) => const QuestionSelectionScreen(),
      ),
      GoRoute(
        path: '/paper-generation/editor',
        builder: (context, state) => const PaperEditorScreen(),
      ),
      GoRoute(
        path: '/paper-generation/header',
        builder: (context, state) => const HeaderEditorScreen(),
      ),
      GoRoute(
        path: '/paper-generation/preview',
        builder: (context, state) => const PDFPreviewScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'The page you are looking for does not exist.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go('/dashboard'),
              child: const Text('Go to Dashboard'),
            ),
          ],
        ),
      ),
    ),
  );
}