import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:paper_generator_app/providers/auth_provider.dart';
import 'package:paper_generator_app/providers/paper_provider.dart';
import 'package:paper_generator_app/providers/question_provider.dart';
import 'package:paper_generator_app/providers/notification_provider.dart';
import 'package:paper_generator_app/routes/app_router.dart';
import 'package:paper_generator_app/utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize providers
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => PaperProvider()),
        ChangeNotifierProvider(create: (_) => QuestionProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: const PaperGeneratorApp(),
    ),
  );
}

class PaperGeneratorApp extends StatelessWidget {
  const PaperGeneratorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Paper Generator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
    );
  }
}