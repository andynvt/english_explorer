import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../widgets/common/app_logo.dart';
import '../../../widgets/common/divider_with_text.dart';
import '../../../widgets/common/labeled_input.dart';
import '../../../widgets/common/link_button.dart';
import '../../../widgets/common/primary_button.dart';
import '../../../widgets/common/social_button.dart';
import '../../../../viewmodels/login_view_model.dart';
import '../../../../data/repositories/auth_repository.dart';
import '../../../../data/repositories/settings_repository.dart';
import '../../../../core/utils/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          LoginViewModel(authRepository: context.read<AuthRepository>(), settingsRepository: context.read<SettingsRepository>()),
      child: const _LoginBody(),
    );
  }
}

class _LoginBody extends StatefulWidget {
  const _LoginBody();

  @override
  State<_LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<_LoginBody> {
  late final TextEditingController _emailCtl;
  late final TextEditingController _passwordCtl;
  @override
  void initState() {
    super.initState();
    _emailCtl = TextEditingController(text: 'user@example.com');
    _passwordCtl = TextEditingController(text: '1234');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vm = context.read<LoginViewModel>();
      vm.initialize();
      if (vm.email.isEmpty) vm.setEmail(_emailCtl.text);
      if (vm.password.isEmpty) vm.setPassword(_passwordCtl.text);
    });
  }

  @override
  void dispose() {
    _emailCtl.dispose();
    _passwordCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<LoginViewModel>();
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
                      Text('Welcome Back!', style: TextStyle(fontSize: 30, color: Color(0xFF171717))),
                      SizedBox(height: 8),
                      Text('Log in to continue your learning journey', style: TextStyle(fontSize: 16, color: Color(0xFF262626))),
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
                        controller: _emailCtl,
                        onChanged: vm.setEmail,
                      ),
                      const SizedBox(height: 16),
                      LabeledInput(
                        label: 'Password',
                        hint: 'Enter your password',
                        prefixIcon: Icons.lock_outline,
                        obscure: vm.obscurePassword,
                        onToggleObscure: vm.toggleObscure,
                        controller: _passwordCtl,
                        onChanged: vm.setPassword,
                      ),
                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.centerRight,
                        child: LinkButton(text: 'Forgot Password?', onTap: () {}),
                      ),
                      const SizedBox(height: 24),
                      vm.isLoading
                          ? const SizedBox(height: 56, child: Center(child: CircularProgressIndicator()))
                          : PrimaryButton(
                              label: 'Log In',
                              onPressed: () async {
                                final ok = await vm.login();
                                if (ok) {
                                  if (context.mounted) {
                                    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                                  }
                                } else {
                                  if (context.mounted) {
                                    final msg = vm.error ?? 'Login failed';
                                    await showDialog(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        title: const Text('Login Failed'),
                                        content: Text(msg),
                                        actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('OK'))],
                                      ),
                                    );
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
                          SocialButton(
                            icon: Icons.g_mobiledata,
                            label: 'Google',
                            onPressed: () async {
                              final ok = await vm.loginGoogle();
                              if (!ok && context.mounted) {
                                await showDialog(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: const Text('Login Failed'),
                                    content: const Text('Google sign-in failed'),
                                    actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('OK'))],
                                  ),
                                );
                              }
                            },
                          ),
                          SocialButton(
                            icon: Icons.facebook,
                            label: 'Facebook',
                            onPressed: () async {
                              final ok = await vm.loginFacebook();
                              if (!ok && context.mounted) {
                                await showDialog(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: const Text('Login Failed'),
                                    content: const Text('Facebook sign-in failed'),
                                    actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('OK'))],
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account?", style: TextStyle(fontSize: 16, color: Color(0xFF525252))),
                          const SizedBox(width: 8),
                          LinkButton(text: 'Sign Up', onTap: () => Navigator.of(context).pushReplacementNamed(AppRoutes.signup)),
                        ],
                      ),
                      const SizedBox.shrink(),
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
