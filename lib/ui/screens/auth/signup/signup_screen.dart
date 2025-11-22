import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../viewmodels/signup_view_model.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../../data/repositories/settings_repository.dart';
import '../../../widgets/common/app_logo.dart';
import '../../../widgets/common/labeled_input.dart';
import '../../../widgets/common/link_button.dart';
import '../../../widgets/common/primary_button.dart';
import '../../../widgets/common/divider_with_text.dart';
import '../../../widgets/common/social_button.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          SignupViewModel(authRepository: context.read<AuthRepository>(), settingsRepository: context.read<SettingsRepository>()),
      child: const _SignupBody(),
    );
  }
}

class _SignupBody extends StatelessWidget {
  const _SignupBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SignupViewModel>();
    final size = MediaQuery.of(context).size;
    final headerH = size.height * 0.38;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: headerH,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF32F08D), Color(0xFF1BC978)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24, MediaQuery.of(context).padding.top + 24, 24, 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: const [
                      AppLogo(),
                      SizedBox(height: 32),
                      Text('Start Learning Today', style: TextStyle(fontSize: 30, color: Color(0xFF171717))),
                      SizedBox(height: 8),
                      Text('Create your account to explore English', style: TextStyle(fontSize: 16, color: Color(0xFF262626))),
                    ],
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -40),
                child: Container(
                  width: double.infinity,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
                  ),
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LabeledInput(
                        label: 'Email',
                        hint: 'your.email@example.com',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        onChanged: vm.setEmail,
                      ),
                      const SizedBox(height: 16),
                      LabeledInput(
                        label: 'Password',
                        hint: 'Enter your password',
                        prefixIcon: Icons.lock_outline,
                        obscure: vm.obscurePassword,
                        onToggleObscure: vm.toggleObscure1,
                        onChanged: vm.setPassword,
                      ),
                      const SizedBox(height: 16),
                      LabeledInput(
                        label: 'Confirm Password',
                        hint: 'Re-enter your password',
                        prefixIcon: Icons.lock_outline,
                        obscure: vm.obscureConfirm,
                        onToggleObscure: vm.toggleObscure2,
                        onChanged: vm.setConfirm,
                      ),
                      const SizedBox(height: 24),
                      vm.isLoading
                          ? const SizedBox(height: 56, child: Center(child: CircularProgressIndicator()))
                          : PrimaryButton(
                              label: 'Sign Up',
                              onPressed: () async {
                                final ok = await vm.signup();
                                if (ok) {
                                  if (context.mounted) {
                                    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                                  }
                                }
                              },
                            ),
                      const SizedBox(height: 40),
                      const DividerWithText(text: 'or continue with'),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SocialButton(icon: Icons.g_translate, label: 'Google', onPressed: () {}),
                          SocialButton(icon: Icons.facebook, label: 'Facebook', onPressed: () {}),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Already have an account?', style: TextStyle(fontSize: 16, color: Color(0xFF525252))),
                          const SizedBox(width: 8),
                          LinkButton(text: 'Log In', onTap: () => Navigator.of(context).pushReplacementNamed(AppRoutes.login)),
                        ],
                      ),
                      if (vm.error != null) ...[
                        const SizedBox(height: 16),
                        Text(vm.error!, style: const TextStyle(color: Colors.red)),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
