import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/sentence_item.dart';
import '../../../viewmodels/home_view_model.dart';

class SentenceTile extends StatelessWidget {
  final SentenceItem item;
  const SentenceTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<HomeViewModel>();
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x1A000000), blurRadius: 3, offset: Offset(0, 1)),
          BoxShadow(color: Color(0x1A000000), blurRadius: 2, offset: Offset(0, 1)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(item.text, style: const TextStyle(fontSize: 16, color: Color(0xFF404040))),
          ),
          IconButton(icon: const Icon(Icons.volume_up_outlined, size: 20), onPressed: () => vm.playSentenceAudio(item)),
        ],
      ),
    );
  }
}
