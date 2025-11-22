import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_routes.dart';
import '../../../viewmodels/app_view_model.dart';
import '../../../data/repositories/settings_repository.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final appVM = context.read<AppViewModel>();
      final settings = context.read<SettingsRepository>();
      final navigator = Navigator.of(context);
      await appVM.initialize();
      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final logged = await settings.isLoggedIn();
        if (!mounted) return;
        final route = logged ? AppRoutes.home : AppRoutes.onboarding;
        navigator.pushReplacementNamed(route);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
