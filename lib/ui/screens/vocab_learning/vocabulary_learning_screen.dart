import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/vocabulary_learning_view_model.dart';
import '../../../data/repositories/journal_repository.dart';
import '../../widgets/common/app_logo.dart';

class VocabularyLearningScreen extends StatelessWidget {
  const VocabularyLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => VocabularyLearningViewModel(journalRepository: context.read<JournalRepository>()),
      child: const _VocabularyLearningBody(),
    );
  }
}

class _VocabularyLearningBody extends StatefulWidget {
  const _VocabularyLearningBody();

  @override
  State<_VocabularyLearningBody> createState() => _VocabularyLearningBodyState();
}

class _VocabularyLearningBodyState extends State<_VocabularyLearningBody> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final filter = args != null ? args['context'] as String? : null;
    if (filter != null) {
      final vm = context.read<VocabularyLearningViewModel>();
      final idx = vm.lessons.indexWhere((l) => l.context == filter);
      if (idx >= 0) vm.index = idx;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<VocabularyLearningViewModel>();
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
              child: Text('${vm.current.context} Vocabulary', style: const TextStyle(fontSize: 24, color: Color(0xFF262626))),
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
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(color: Color(0x1A000000), blurRadius: 15, offset: Offset(0, 10)),
                        BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        Image.network(vm.current.imageUrl, height: 271, width: double.infinity, fit: BoxFit.cover),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(vm.current.title, style: const TextStyle(fontSize: 30, color: Color(0xFF262626))),
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF32F08D),
                                      borderRadius: BorderRadius.circular(32768),
                                      boxShadow: const [
                                        BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
                                        BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2)),
                                      ],
                                    ),
                                    child: IconButton(
                                      icon: const Icon(Icons.volume_up_outlined, color: Colors.white),
                                      onPressed: vm.playAudio,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text('/${vm.current.ipa}/', style: const TextStyle(fontSize: 18, color: Color(0xFF737373))),
                              const SizedBox(height: 24),
                              const Text('Meaning', style: TextStyle(fontSize: 14, color: Color(0xFF525252))),
                              const SizedBox(height: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8FBF3),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: const EdgeInsets.fromLTRB(16, 16, 26, 17),
                                child: Text(vm.current.meaning, style: const TextStyle(fontSize: 16, color: Color(0xFF404040))),
                              ),
                              const SizedBox(height: 32),
                              Container(
                                height: 56,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFAFAFA),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                height: 56,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFAFAFA),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        vm.current.example,
                                        style: const TextStyle(fontSize: 16, color: Color(0xFF404040)),
                                      ),
                                    ),
                                    const Icon(Icons.volume_up_outlined, size: 20),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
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
}
