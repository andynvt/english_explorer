import 'package:flutter/material.dart';
import '../../../viewmodels/lessons_view_model.dart';

class LessonCard extends StatelessWidget {
  final LessonCategory item;
  final VoidCallback? onTap;
  const LessonCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 168,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Color(0x1A000000), blurRadius: 6, offset: Offset(0, 4)),
            BoxShadow(color: Color(0x1A000000), blurRadius: 4, offset: Offset(0, 2)),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 108,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      'https://picsum.photos/seed/${item.imageKey}/400/300',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0x66000000), Color(0x00000000)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    bottom: 13,
                    child: Text(item.title, style: const TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ],
              ),
            ),
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const Icon(Icons.menu_book_outlined, size: 16),
                  const SizedBox(width: 8),
                  Text('${item.count} ${item.unit}', style: const TextStyle(fontSize: 14, color: Color(0xFF525252))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
