import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_routes.dart';
import '../../../viewmodels/lessons_view_model.dart';
import '../../widgets/components/section_header.dart';
import '../../widgets/components/lesson_card.dart';

class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (_) => LessonsViewModel(), child: const _LessonsBody());
  }
}

class LessonsContent extends StatelessWidget {
  const LessonsContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (_) => LessonsViewModel(), child: const _LessonsInner());
  }
}

class _LessonsBody extends StatelessWidget {
  const _LessonsBody();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFFAFAFA),
      body: SafeArea(child: _LessonsInner()),
    );
  }
}

class _LessonsInner extends StatelessWidget {
  const _LessonsInner();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<LessonsViewModel>();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const Text('Lessons', style: TextStyle(fontSize: 30, color: Color(0xFF262626))),
                const SizedBox(height: 16),
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F3F5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE5E5E5)),
                  ),
                  padding: const EdgeInsets.only(left: 47, right: 11),
                  child: Row(
                    children: [
                      const Icon(Icons.search, size: 20, color: Color(0xFF717182)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          onChanged: vm.setQuery,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search categories...',
                            hintStyle: TextStyle(fontSize: 16, color: Color(0xFF717182)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(icon: Icons.menu_book_outlined, title: 'Vocabulary Lessons'),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 16,
                  children: vm
                      .filtered(vm.vocab)
                      .map(
                        (e) => LessonCard(
                          item: e,
                          onTap: () => Navigator.of(context).pushNamed(AppRoutes.lessonDetail, arguments: {'context': e.title}),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(icon: Icons.chat_bubble_outline, title: 'Sentence Lessons'),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 16,
                  children: vm
                      .filtered(vm.sentences)
                      .map(
                        (e) => LessonCard(
                          item: e,
                          onTap: () => Navigator.of(context).pushNamed(AppRoutes.lessonDetail, arguments: {'context': e.title}),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
