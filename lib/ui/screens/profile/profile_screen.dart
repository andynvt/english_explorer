import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_routes.dart';
import '../../../viewmodels/profile_view_model.dart';
import '../../widgets/common/app_logo.dart';
import '../../widgets/components/stat_card.dart';
import '../../widgets/components/setting_row.dart';
import '../../../data/repositories/settings_repository.dart';
import '../../widgets/components/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProfileViewModel(settingsRepository: context.read<SettingsRepository>())..initialize(),
      child: const _ProfileBody(),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileViewModel>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: const AppLogo(boxSize: 40),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF32F08D), Color(0xFF28D07A)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 120),
              child: Column(
                children: [
                  Container(
                    height: 348,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF32F08D), Color(0xFF28D07A)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
                      boxShadow: [
                        BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
                        BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2)),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 24),
                          Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32768),
                              border: Border.all(color: Colors.white, width: 4),
                              boxShadow: const [
                                BoxShadow(color: Color(0x1A000000), blurRadius: 15, offset: Offset(0, 10)),
                                BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
                              ],
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: const ColoredBox(color: Colors.black12),
                          ),
                          const SizedBox(height: 16),
                          Text(vm.name, style: const TextStyle(fontSize: 24, color: Color(0xFF171717))),
                          const SizedBox(height: 4),
                          Text(vm.email, style: const TextStyle(fontSize: 14, color: Color(0xFF262626))),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: StatCard(value: vm.wordsLearned.toString(), label: 'Words Learned'),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: StatCard(value: vm.sentencesLearned.toString(), label: 'Sentences Learned'),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: StatCard(value: vm.placesExplored.toString(), label: 'Places Explored'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Settings', style: TextStyle(fontSize: 18, color: Color(0xFF262626))),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1)),
                          BoxShadow(color: Color(0x1A000000), blurRadius: 2, offset: Offset(0, 1)),
                        ],
                      ),
                      child: Column(
                        children: [
                          SettingRow(
                            icon: Icons.notifications_none,
                            title: 'Notifications',
                            value: vm.notificationsOn ? 'On' : 'Off',
                            onTap: vm.toggleNotifications,
                          ),
                          SettingRow(
                            icon: Icons.language_outlined,
                            title: 'Language',
                            value: vm.language,
                            onTap: () => _showLanguagePicker(context),
                          ),
                          SettingRow(icon: Icons.lock_outline, title: 'Privacy', onTap: () {}),
                          SettingRow(icon: Icons.info_outline, title: 'About', value: vm.version, onTap: () {}),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: SizedBox(
                      height: 56,
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.logout, color: Color(0xFFFB2C36)),
                        label: const Text('Sign Out', style: TextStyle(color: Color(0xFFFB2C36), fontSize: 16)),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          side: const BorderSide(color: Color(0xFFE5E5E5)),
                        ),
                        onPressed: () {
                          Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text('English Explorer © 2024', style: TextStyle(fontSize: 12, color: Color(0xFFA1A1A1))),
                  const SizedBox(height: 4),
                  const Text('Made with ❤ for language learners', style: TextStyle(fontSize: 12, color: Color(0xFFA1A1A1))),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNav(
                index: 4,
                onChanged: (i) {
                  if (i == 0) {
                    Navigator.of(context).pushNamed(AppRoutes.home);
                  } else if (i == 1) {
                    Navigator.of(context).pushNamed(AppRoutes.camera);
                  } else if (i == 2) {
                    Navigator.of(context).pushNamed(AppRoutes.lessons);
                  } else if (i == 3) {
                    Navigator.of(context).pushNamed(AppRoutes.journal);
                  } else if (i == 4) {
                    // Already on Profile
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileContent extends StatelessWidget {
  const ProfileContent({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileViewModel>();
    return Column(
      children: [
        Container(
          height: 348,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF32F08D), Color(0xFF28D07A)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(24), bottomRight: Radius.circular(24)),
            boxShadow: [
              BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
              BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 64, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32768),
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: const [
                      BoxShadow(color: Color(0x1A000000), blurRadius: 15, offset: Offset(0, 10)),
                      BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
                    ],
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: const ColoredBox(color: Colors.black12),
                ),
                const SizedBox(height: 16),
                Text(vm.name, style: const TextStyle(fontSize: 24, color: Color(0xFF171717))),
                const SizedBox(height: 4),
                Text(vm.email, style: const TextStyle(fontSize: 14, color: Color(0xFF262626))),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: StatCard(value: vm.wordsLearned.toString(), label: 'Words Learned'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(value: vm.sentencesLearned.toString(), label: 'Sentences Learned'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(value: vm.placesExplored.toString(), label: 'Places Explored'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Settings', style: TextStyle(fontSize: 18, color: Color(0xFF262626))),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1)),
                BoxShadow(color: Color(0x1A000000), blurRadius: 2, offset: Offset(0, 1)),
              ],
            ),
            child: Column(
              children: [
                SettingRow(
                  icon: Icons.notifications_none,
                  title: 'Notifications',
                  value: vm.notificationsOn ? 'On' : 'Off',
                  onTap: vm.toggleNotifications,
                ),
                SettingRow(
                  icon: Icons.language_outlined,
                  title: 'Language',
                  value: vm.language,
                  onTap: () => _showLanguagePicker(context),
                ),
                SettingRow(icon: Icons.lock_outline, title: 'Privacy', onTap: () {}),
                SettingRow(icon: Icons.info_outline, title: 'About', value: vm.version, onTap: () {}),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SizedBox(
            height: 56,
            width: double.infinity,
            child: OutlinedButton.icon(
              icon: const Icon(Icons.logout, color: Color(0xFFFB2C36)),
              label: const Text('Sign Out', style: TextStyle(color: Color(0xFFFB2C36), fontSize: 16)),
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                side: const BorderSide(color: Color(0xFFE5E5E5)),
              ),
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
              },
            ),
          ),
        ),
        const SizedBox(height: 32),
        const Text('English Explorer © 2024', style: TextStyle(fontSize: 12, color: Color(0xFFA1A1A1))),
        const SizedBox(height: 4),
        const Text('Made with ❤ for language learners', style: TextStyle(fontSize: 12, color: Color(0xFFA1A1A1))),
      ],
    );
  }
}

Future<void> _showLanguagePicker(BuildContext context) async {
  final vm = context.read<ProfileViewModel>();
  final langs = ['English', 'Vietnamese', 'Spanish', 'French', 'German', 'Japanese', 'Chinese'];
  await showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
    ),
    builder: (_) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 48,
            height: 4,
            decoration: BoxDecoration(color: const Color(0xFFD4D4D4), borderRadius: BorderRadius.circular(32768)),
          ),
          const SizedBox(height: 12),
          ...langs.map(
            (l) => ListTile(
              title: Text(l),
              trailing: vm.language == l ? const Icon(Icons.check, color: Color(0xFF32F08D)) : null,
              onTap: () async {
                await vm.setLanguage(l);
                Navigator.of(context).pop();
              },
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    ),
  );
}
