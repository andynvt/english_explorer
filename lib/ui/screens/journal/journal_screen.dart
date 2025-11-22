import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/journal_view_model.dart';
import '../../../data/repositories/journal_repository.dart';
import '../../widgets/common/app_logo.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => JournalViewModel(journalRepository: context.read<JournalRepository>())..initialize(),
      child: const _JournalContent(),
    );
  }
}

class JournalContent extends StatelessWidget {
  const JournalContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => JournalViewModel(journalRepository: context.read<JournalRepository>())..initialize(),
      child: const _JournalContent(),
    );
  }
}

class _JournalContent extends StatelessWidget {
  const _JournalContent();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<JournalViewModel>();
    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.white, scrolledUnderElevation: 0, title: const AppLogo(boxSize: 40)),
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SizedBox(height: 16),
                    Text('My Journal', style: TextStyle(fontSize: 30, color: Color(0xFF262626))),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Your saved progress', style: TextStyle(fontSize: 14, color: Color(0xFF525252))),
                    Row(
                      children: [
                        Text('Recent', style: TextStyle(fontSize: 14, color: Color(0xFF525252))),
                        SizedBox(width: 7),
                        Icon(Icons.keyboard_arrow_down, size: 16),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => vm.setTab(JournalTab.vocabulary),
                          child: Container(
                            height: 39,
                            margin: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: vm.tab == JournalTab.vocabulary ? Colors.white : Colors.transparent,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: vm.tab == JournalTab.vocabulary
                                  ? const [BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1))]
                                  : null,
                            ),
                            alignment: Alignment.center,
                            child: const Text('Vocabulary', style: TextStyle(fontSize: 14)),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => vm.setTab(JournalTab.sentences),
                          child: Container(
                            height: 39,
                            margin: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: vm.tab == JournalTab.sentences ? Colors.white : Colors.transparent,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: vm.tab == JournalTab.sentences
                                  ? const [BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1))]
                                  : null,
                            ),
                            alignment: Alignment.center,
                            child: const Text('Sentences', style: TextStyle(fontSize: 14)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                child: Column(
                  children: [
                    if (vm.tab == JournalTab.vocabulary)
                      ...vm.entries
                          .map(
                            (e) => _JournalItem(
                              title: e.title,
                              pron: e.pronunciation,
                              dateText: vm.recency(e.createdAt),
                              onPlay: () => vm.playAudio(e),
                            ),
                          )
                          .map((w) => Padding(padding: const EdgeInsets.only(bottom: 12), child: w))
                    else
                      ...vm.sentences
                          .map(
                            (s) => _SentenceItem(
                              text: s.text,
                              contextLabel: s.context,
                              dateText: vm.recency(s.createdAt),
                              onPlay: () => vm.speakSentence(s),
                            ),
                          )
                          .map((w) => Padding(padding: const EdgeInsets.only(bottom: 12), child: w)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _JournalItem extends StatelessWidget {
  final String title;
  final String pron;
  final String dateText;
  final VoidCallback onPlay;
  const _JournalItem({required this.title, required this.pron, required this.dateText, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 104,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1)),
          BoxShadow(color: Color(0x1A000000), blurRadius: 2, offset: Offset(0, 1)),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              width: 64,
              height: 64,
              child: Builder(
                builder: (context) {
                  final img = context.read<JournalViewModel>().imageFor(title);
                  if (img == null || img.isEmpty) {
                    return const ColoredBox(color: Color(0xFFF5F5F5));
                  }
                  return Image.network(img, fit: BoxFit.cover);
                },
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, color: Color(0xFF262626))),
                const SizedBox(height: 4),
                Text('/$pron/', style: const TextStyle(fontSize: 14, color: Color(0xFF737373))),
                const SizedBox(height: 4),
                Text(dateText, style: const TextStyle(fontSize: 12, color: Color(0xFFA1A1A1))),
              ],
            ),
          ),
          IconButton(
            onPressed: onPlay,
            icon: const Icon(Icons.volume_up_outlined, color: Color(0xFF32F08D)),
          ),
        ],
      ),
    );
  }
}

class _SentenceItem extends StatelessWidget {
  final String text;
  final String contextLabel;
  final String dateText;
  final VoidCallback onPlay;
  const _SentenceItem({required this.text, required this.contextLabel, required this.dateText, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 90),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1)),
          BoxShadow(color: Color(0x1A000000), blurRadius: 2, offset: Offset(0, 1)),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(text, style: const TextStyle(fontSize: 16, color: Color(0xFF404040))),
              ),
              IconButton(
                onPressed: onPlay,
                icon: const Icon(Icons.volume_up_outlined, color: Color(0xFF32F08D), size: 20),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8FBF3),
                  borderRadius: BorderRadius.circular(32768),
                  border: Border.all(color: const Color(0x4D32F08D)),
                ),
                child: Text(
                  contextLabel,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF0D9960), fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(width: 8),
              Text(dateText, style: const TextStyle(fontSize: 12, color: Color(0xFFA1A1A1))),
            ],
          ),
        ],
      ),
    );
  }
}
