import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_routes.dart';
import '../../../viewmodels/camera_view_model.dart';
import '../../../data/repositories/journal_repository.dart';
import '../../widgets/common/app_logo.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CameraViewModel(journalRepository: context.read<JournalRepository>()),
      child: const _CameraBody(),
    );
  }
}

class _CameraBody extends StatelessWidget {
  const _CameraBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CameraViewModel>();
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        scrolledUnderElevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0x99000000), Color(0x00000000)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        leading: IconButton(
          onPressed: () {
            final nav = Navigator.of(context);
            if (nav.canPop()) {
              nav.pop();
            } else {
              nav.pushReplacementNamed(AppRoutes.home);
            }
          },
          icon: const Icon(Icons.close),
        ),
        title: const AppLogo(primaryTextColor: Colors.white, secondaryTextColor: Color(0xB3FFFFFF), iconColor: Colors.white),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.camera_alt_outlined))],
      ),
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF262626), Color(0xFF171717)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              width: double.infinity,
              height: double.infinity,
            ),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0x99000000), Color(0x00000000)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      Container(
                        height: 48,
                        width: MediaQuery.of(context).size.width - 48,
                        decoration: BoxDecoration(color: const Color(0x66000000), borderRadius: BorderRadius.circular(32768)),
                        padding: const EdgeInsets.all(4),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => vm.setMode(CameraMode.scan),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: vm.mode == CameraMode.scan ? Colors.white : Colors.transparent,
                                    borderRadius: BorderRadius.circular(32768),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                                  child: Center(
                                    child: Text(
                                      'Scan',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: vm.mode == CameraMode.scan ? Colors.black : Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => vm.setMode(CameraMode.liveTranslate),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: vm.mode == CameraMode.liveTranslate ? Colors.white : Colors.transparent,
                                    borderRadius: BorderRadius.circular(32768),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                                  child: Center(
                                    child: Text(
                                      'Live Translate',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: vm.mode == CameraMode.liveTranslate ? Colors.black : Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Stack(
                    children: [
                      const Center(
                        child: Text('Camera View', style: TextStyle(fontSize: 18, color: Color(0x99FFFFFF))),
                      ),
                      Positioned(
                        left: MediaQuery.of(context).size.width * 0.13,
                        top: MediaQuery.of(context).size.height * 0.22,
                        child: _tag('Coffee Cup'),
                      ),
                      Positioned(
                        left: MediaQuery.of(context).size.width * 0.54,
                        top: MediaQuery.of(context).size.height * 0.35,
                        child: _tag('Laptop'),
                      ),
                      Positioned(
                        left: MediaQuery.of(context).size.width * 0.30,
                        top: MediaQuery.of(context).size.height * 0.55,
                        child: _tag('Notebook'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    vm.capture();
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => _DetailsSheet(vm: vm, hostContext: context),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFF32F08D), width: 4),
                      borderRadius: BorderRadius.circular(32768),
                      boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 25, offset: Offset(0, 12))],
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(color: const Color(0x3332F08D), borderRadius: BorderRadius.circular(32768)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleIcon(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(color: const Color(0x33FFFFFF), borderRadius: BorderRadius.circular(32768)),
      child: Icon(icon, color: Colors.white, size: 24),
    );
  }

  Widget _backButton(BuildContext context) {
    return InkWell(
      onTap: () {
        final nav = Navigator.of(context);
        if (nav.canPop()) {
          nav.pop();
        } else {
          nav.pushReplacementNamed(AppRoutes.home);
        }
      },
      child: _circleIcon(Icons.close),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF32F08D),
        borderRadius: BorderRadius.circular(32768),
        boxShadow: const [
          BoxShadow(color: Color(0x1A000000), blurRadius: 15, offset: Offset(0, 10)),
          BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
        ],
        border: Border.all(color: Colors.white70, width: 2),
      ),
      child: Text(text, style: const TextStyle(fontSize: 14, color: Color(0xFF171717))),
    );
  }
}

class _DetailsSheet extends StatelessWidget {
  final CameraViewModel vm;
  final BuildContext hostContext;
  const _DetailsSheet({required this.vm, required this.hostContext});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [BoxShadow(color: Color(0x66000000), blurRadius: 50, offset: Offset(0, -12))],
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 128),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                width: 48,
                height: 4,
                decoration: BoxDecoration(color: const Color(0xFFD4D4D4), borderRadius: BorderRadius.circular(32768)),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(vm.title ?? '', style: const TextStyle(fontSize: 24, color: Color(0xFF262626))),
                IconButton(onPressed: () {}, icon: const Icon(Icons.volume_up_outlined, size: 20)),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Pronunciation', style: TextStyle(fontSize: 14, color: Color(0xFF525252))),
            const SizedBox(height: 8),
            Container(
              height: 84,
              decoration: BoxDecoration(color: const Color(0xFFE8FBF3), borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text('/${vm.pronunciation ?? ''}/', style: const TextStyle(fontSize: 18, color: Color(0xFF262626))),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Example Sentence', style: TextStyle(fontSize: 14, color: Color(0xFF525252))),
            const SizedBox(height: 8),
            Container(
              height: 56,
              decoration: BoxDecoration(color: const Color(0xFFFAFAFA), borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(vm.example ?? '', style: const TextStyle(fontSize: 16, color: Color(0xFF404040))),
                  ),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.volume_up_outlined, size: 20)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 56,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF32F08D),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: vm.saving
                    ? null
                    : () async {
                        await vm.saveToJournal();
                        if (context.mounted) {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(hostContext).showSnackBar(const SnackBar(content: Text('Saved to your journal')));
                        }
                      },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.bookmark_border, color: Color(0xFF171717), size: 16),
                    SizedBox(width: 8),
                    Text(
                      'Save to Journal',
                      style: TextStyle(fontSize: 14, color: Color(0xFF171717), fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
