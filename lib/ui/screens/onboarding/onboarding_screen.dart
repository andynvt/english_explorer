import 'package:flutter/material.dart';
import '../../../core/utils/app_routes.dart';
import '../../widgets/common/app_logo.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  final List<_OnboardPage> _pages = const [
    _OnboardPage(
      title: 'Learn English Anywhere',
      description:
          "Discover vocabulary and phrases based on your location. Whether you're at a cafe, park, or market, learn relevant words in context.",
      icon: Icons.location_on_outlined,
      gradient: [Color(0xFF32F08D), Color(0xFF1BC978)],
    ),
    _OnboardPage(
      title: 'Point, Scan & Learn',
      description:
          'Use your camera to identify objects around you. Get instant translations and pronunciations with AR object recognition.',
      icon: Icons.camera_alt_outlined,
      gradient: [Color(0xFF1BC978), Color(0xFF0FA968)],
    ),
    _OnboardPage(
      title: 'Save & Review',
      description:
          'Build your personal learning journal. Save words and phrases you want to remember and review them anytime.',
      icon: Icons.bookmark_border,
      gradient: [Color(0xFF1BC978), Color(0xFF32F08D)],
    ),
    _OnboardPage(
      title: 'Structured Lessons',
      description:
          'Master vocabulary and sentences through organized lessons by category. Practice pronunciation and track your progress.',
      icon: Icons.menu_book_outlined,
      gradient: [Color(0xFF32F08D), Color(0xFF2BE086)],
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goNext() {
    if (_index < _pages.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
    } else {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: const AppLogo(),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pushReplacementNamed(AppRoutes.login), child: const Text('Skip')),
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (_, i) {
                  final p = _pages[i];
                  return _OnboardContent(page: p, height: size.height - 88, index: _index);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  _DotsIndicator(length: _pages.length, index: _index),
                  const SizedBox(height: 16),
                  _PrimaryButton(label: _index == _pages.length - 1 ? 'Get Started' : 'Next', onPressed: _goNext),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardContent extends StatelessWidget {
  final _OnboardPage page;
  final double height;
  final int index;

  const _OnboardContent({required this.page, required this.height, required this.index});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          width: 192,
          height: 192,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(color: Color(0x1A000000), blurRadius: 25, spreadRadius: 0, offset: Offset(0, 20)),
              BoxShadow(color: Color(0x1A000000), blurRadius: 10, spreadRadius: 0, offset: Offset(0, 8)),
            ],
            gradient: LinearGradient(colors: page.gradient, begin: Alignment.topCenter, end: Alignment.bottomCenter),
          ),
          child: Center(
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(color: const Color(0x33FFFFFF), shape: BoxShape.circle),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                switchInCurve: Curves.easeOutBack,
                switchOutCurve: Curves.easeInBack,
                child: Icon(page.icon, key: ValueKey(page.title), size: 80, color: Colors.black87),
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Text(page.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 30, color: Color(0xFF171717))),
              const SizedBox(height: 8),
              Text(page.description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, height: 1.6, color: Color(0xFF525252))),
            ],
          ),
        ),
      ],
    );
  }
}

class _OnboardPage {
  final String title;
  final String description;
  final IconData icon;
  final List<Color> gradient;
  const _OnboardPage({required this.title, required this.description, required this.icon, required this.gradient});
}

class _DotsIndicator extends StatelessWidget {
  final int length;
  final int index;
  const _DotsIndicator({required this.length, required this.index});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(length, (i) {
          final active = i == index;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 8,
            width: active ? 24 : 8,
            decoration: BoxDecoration(
              color: active ? const Color(0xFF32F08D) : const Color(0xFFD4D4D4),
              borderRadius: BorderRadius.circular(10000),
            ),
          );
        }),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _PrimaryButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: 361,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF32F08D),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Text(label, style: const TextStyle(color: Color(0xFF171717), fontSize: 14, fontWeight: FontWeight.w500)),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, size: 16, color: Colors.black87),
          ],
        ),
      ),
    );
  }
}
