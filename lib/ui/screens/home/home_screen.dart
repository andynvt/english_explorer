import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/app_routes.dart';
import '../../../viewmodels/home_view_model.dart';
import '../../widgets/common/app_logo.dart';
import '../../widgets/components/context_chip.dart';
import '../../widgets/components/vocabulary_card.dart';
import '../../widgets/components/sentence_tile.dart';
import '../../widgets/components/action_camera_card.dart';
import '../../widgets/components/bottom_nav.dart';
import '../../../viewmodels/profile_view_model.dart';
import '../../../data/repositories/settings_repository.dart';
import '../profile/profile_screen.dart';
import '../../widgets/components/location_selector.dart';
import '../../../core/services/location_service.dart';
import '../journal/journal_screen.dart';
import '../lessons/lessons_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          HomeViewModel(settingsRepository: context.read<SettingsRepository>(), locationService: context.read<LocationService>())
            ..initialize(),
      child: const _HomeBody(),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody();

  Widget _homeContent(BuildContext context, HomeViewModel vm) {
    return SingleChildScrollView(
      clipBehavior: Clip.none,
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF32F08D), Color(0xFF28D07A)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            constraints: const BoxConstraints(minHeight: 240),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const Text('Explore English Around You', style: TextStyle(fontSize: 30, color: Color(0xFF171717))),
                const SizedBox(height: 8),
                InkWell(
                  onTap: () async {
                    final res = await Navigator.of(context).pushNamed(AppRoutes.selectLocation);
                    if (res is String) {
                      vm.selectContext(res);
                    }
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.place_outlined, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        'Current context: ${vm.currentContext}',
                        style: const TextStyle(fontSize: 14, color: Color(0xFF262626)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1)),
                BoxShadow(color: Color(0x1A000000), blurRadius: 2, offset: Offset(0, 1)),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Choose Your Context', style: TextStyle(fontSize: 14, color: Color(0xFF525252))),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ...vm.contexts.map(
                        (c) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ContextChip(label: c, selected: vm.currentContext == c, onTap: () => vm.selectContext(c)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Vocabulary to Learn Here', style: TextStyle(fontSize: 20, color: Color(0xFF262626))),
                Text('See all', style: TextStyle(fontSize: 14, color: Color(0xFF32F08D))),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 224,
            child: ListView.builder(
              clipBehavior: Clip.none,
              padding: const EdgeInsets.only(left: 24, right: 8),
              scrollDirection: Axis.horizontal,
              itemCount: vm.vocab.length,
              itemBuilder: (context, index) => VocabularyCard(item: vm.vocab[index]),
            ),
          ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Useful Sentences Here', style: TextStyle(fontSize: 20, color: Color(0xFF262626))),
                Text('See all', style: TextStyle(fontSize: 14, color: Color(0xFF32F08D))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                ...vm.sentences.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SentenceTile(item: s),
                  ),
                ),
              ],
            ),
          ),
          ActionCameraCard(
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.camera);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeViewModel>();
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
        top: false,
        child: IndexedStack(
          index: vm.tabIndex,
          children: [
            _homeContent(context, vm),
            const Center(child: Text('Camera')),
            const LessonsContent(),
            const JournalContent(),
            ChangeNotifierProvider(
              create: (_) => ProfileViewModel(settingsRepository: context.read<SettingsRepository>())..initialize(),
              child: const SingleChildScrollView(padding: EdgeInsets.only(bottom: 16), child: ProfileContent()),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        index: vm.tabIndex,
        onChanged: (i) {
          if (i == 1) {
            Navigator.of(context).pushNamed(AppRoutes.camera);
          } else {
            vm.setTab(i);
          }
        },
      ),
    );
  }
}
