import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/sentence_learning_view_model.dart';
import '../../../data/repositories/journal_repository.dart';
import '../../widgets/common/app_logo.dart';
import '../../widgets/components/breakdown_badge.dart';

class SentenceLearningScreen extends StatelessWidget {
  const SentenceLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SentenceLearningViewModel(journalRepository: context.read<JournalRepository>()),
      child: const _SentenceLearningBody(),
    );
  }
}

class _SentenceLearningBody extends StatefulWidget {
  const _SentenceLearningBody();

  @override
  State<_SentenceLearningBody> createState() => _SentenceLearningBodyState();
}

class _SentenceLearningBodyState extends State<_SentenceLearningBody> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final filter = args != null ? args['context'] as String? : null;
    if (filter != null) {
      final vm = context.read<SentenceLearningViewModel>();
      final idx = vm.lessons.indexWhere((l) => l.context == filter);
      if (idx >= 0) vm.index = idx;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SentenceLearningViewModel>();
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF525252)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const AppLogo(boxSize: 36, boxBackgroundColor: Color(0xFF32F08D)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('${vm.current.context} Phrases', style: const TextStyle(fontSize: 24, color: Color(0xFF262626))),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF32F08D), Color(0xFF1BC978)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(vm.current.sentence, style: const TextStyle(fontSize: 24, color: Color(0xFF171717))),
                            ),
                            IconButton(onPressed: vm.playAudio, icon: const Icon(Icons.volume_up_outlined), color: Colors.black),
                          ],
                        ),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: vm.toggleTranslation,
                          child: const Text('Show translation', style: TextStyle(fontSize: 14, color: Color(0xFF262626))),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Word Breakdown', style: TextStyle(fontSize: 14, color: Color(0xFF525252))),
                  const SizedBox(height: 12),
                  Column(
                    children: vm.current.breakdown
                        .map(
                          (b) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: BreakdownBadge(token: b.token, explanation: b.explanation),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                  const Text('Practice', style: TextStyle(fontSize: 14, color: Color(0xFF525252))),
                  const SizedBox(height: 12),
                  _practiceCard(
                    icon: Icons.play_circle_outline,
                    title: 'Shadowing Mode',
                    subtitle: 'Listen and repeat',
                    primary: true,
                  ),
                  const SizedBox(height: 12),
                  _practiceCard(
                    icon: Icons.mic_none,
                    title: 'Repeat After Me',
                    subtitle: 'Practice pronunciation',
                    primary: false,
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
                      onPressed: () async {
                        await vm.saveToJournal();
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.bookmark_border, color: Color(0xFF171717), size: 16),
                          SizedBox(width: 8),
                          Text(
                            'Save to Journal',
                            style: TextStyle(color: Color(0xFF171717), fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: vm.index > 0 ? vm.previous : null,
                    child: const Row(children: [Icon(Icons.chevron_left), SizedBox(width: 4), Text('Previous')]),
                  ),
                  Column(
                    children: [
                      const Text('Progress', style: TextStyle(fontSize: 14, color: Color(0xFF737373))),
                      Text('${vm.index + 1}/${vm.total}', style: const TextStyle(fontSize: 18, color: Color(0xFF262626))),
                    ],
                  ),
                  TextButton(
                    onPressed: vm.index < vm.total - 1 ? vm.next : null,
                    child: const Row(children: [Text('Next'), SizedBox(width: 4), Icon(Icons.chevron_right)]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _practiceCard({required IconData icon, required String title, required String subtitle, required bool primary}) {
    return Container(
      height: 74,
      decoration: BoxDecoration(
        color: primary ? const Color(0xFFE0F9F0) : const Color(0xFFE8FBF3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x4D32F08D)),
      ),
      padding: const EdgeInsets.only(left: 16, right: 118),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: primary ? const Color(0xFF32F08D) : const Color(0xFF1BC978),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, color: Color(0xFF262626))),
                const SizedBox(height: 2),
                const Text('Listen and repeat', style: TextStyle(fontSize: 12, color: Color(0xFF737373))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
