import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/utils/app_routes.dart';
import 'viewmodels/app_view_model.dart';
import 'ui/screens/splash/splash_screen.dart';
import 'ui/screens/home/home_screen.dart';
import 'ui/screens/auth/login/login_screen.dart';
import 'ui/screens/auth/signup/signup_screen.dart';
import 'ui/screens/onboarding/onboarding_screen.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'ui/screens/camera/camera_screen.dart';
import 'ui/screens/lessons/lessons_screen.dart';
import 'ui/screens/lessons/lesson_detail_screen.dart';
import 'ui/screens/journal/journal_screen.dart';
import 'ui/screens/profile/profile_screen.dart';
import 'data/repositories/journal_repository.dart';
import 'core/services/location_service.dart';
import 'ui/screens/sentence_learning/sentence_learning_screen.dart';
import 'ui/screens/vocab_learning/vocabulary_learning_screen.dart';
import 'ui/screens/location/select_location_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppViewModel()),
        Provider(create: (_) => AuthRepository()),
        Provider(create: (_) => SettingsRepository()),
        Provider(create: (_) => JournalRepository()),
        Provider(create: (_) => LocationService()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'English Explorer',
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashScreen(),
          AppRoutes.onboarding: (_) => const OnboardingScreen(),
          AppRoutes.home: (_) => const HomeScreen(),
          AppRoutes.login: (_) => const LoginScreen(),
          AppRoutes.signup: (_) => const SignupScreen(),
          AppRoutes.camera: (_) => const CameraScreen(),
          AppRoutes.lessons: (_) => const LessonsScreen(),
          AppRoutes.journal: (_) => const JournalScreen(),
          AppRoutes.profile: (_) => const ProfileScreen(),
          AppRoutes.sentenceLearning: (_) => const SentenceLearningScreen(),
          AppRoutes.vocabularyLearning: (_) => const VocabularyLearningScreen(),
          AppRoutes.selectLocation: (_) => const SelectLocationScreen(),
          AppRoutes.lessonDetail: (_) => const LessonDetailScreen(),
        },
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E88E5)), useMaterial3: true),
      ),
    );
  }
}
