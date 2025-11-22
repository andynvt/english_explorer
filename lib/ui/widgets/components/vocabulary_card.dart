import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/vocabulary_item.dart';
import '../../../viewmodels/home_view_model.dart';
import '../../widgets/common/subject_image.dart';

class VocabularyCard extends StatelessWidget {
  final VocabularyItem item;
  const VocabularyCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<HomeViewModel>();
    return Container(
      width: 144,
      height: 208,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
          BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SubjectImage(title: item.title),
          Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, color: Color(0xFF262626)),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.volume_up_outlined, size: 20),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(width: 32, height: 32),
                  onPressed: () => vm.playVocabAudio(item),
                ),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }
}
