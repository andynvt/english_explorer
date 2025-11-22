import 'package:flutter/material.dart';
import '../../../core/utils/app_routes.dart';
import '../../widgets/common/app_logo.dart';
import 'package:english_explorer/ui/widgets/common/primary_button.dart';

class LessonDetailScreen extends StatelessWidget {
  const LessonDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final contextName = args != null ? (args['context'] as String? ?? 'Context') : 'Context';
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Text('$contextName Lessons', style: const TextStyle(fontSize: 24, color: Color(0xFF262626))),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1)),
                    BoxShadow(color: Color(0x1A000000), blurRadius: 2, offset: Offset(0, 1)),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Vocabulary', style: TextStyle(fontSize: 18, color: Color(0xFF262626))),
                    const SizedBox(height: 8),
                    const Text('Learn key words in this context', style: TextStyle(fontSize: 14, color: Color(0xFF737373))),
                    const SizedBox(height: 12),
                    PrimaryButton(
                      label: 'Start Vocabulary',
                      onPressed: () {
                        Navigator.of(context).pushNamed(AppRoutes.vocabularyLearning, arguments: {'context': contextName});
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1)),
                    BoxShadow(color: Color(0x1A000000), blurRadius: 2, offset: Offset(0, 1)),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Sentences', style: TextStyle(fontSize: 18, color: Color(0xFF262626))),
                    const SizedBox(height: 8),
                    const Text('Practice useful phrases here', style: TextStyle(fontSize: 14, color: Color(0xFF737373))),
                    const SizedBox(height: 12),
                    PrimaryButton(
                      label: 'Start Sentences',
                      onPressed: () {
                        Navigator.of(context).pushNamed(AppRoutes.sentenceLearning, arguments: {'context': contextName});
                      },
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
