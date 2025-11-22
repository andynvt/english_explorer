import 'package:flutter/foundation.dart';

class LessonCategory {
  final String title;
  final int count;
  final String unit;
  final String imageKey;
  const LessonCategory({required this.title, required this.count, required this.unit, required this.imageKey});
}

class LessonsViewModel extends ChangeNotifier {
  final List<LessonCategory> vocab = const [
    LessonCategory(title: 'Cafe', count: 24, unit: 'words', imageKey: 'cafe'),
    LessonCategory(title: 'Supermarket', count: 32, unit: 'words', imageKey: 'supermarket'),
    LessonCategory(title: 'Airport', count: 28, unit: 'words', imageKey: 'airport'),
    LessonCategory(title: 'Restaurant', count: 30, unit: 'words', imageKey: 'restaurant'),
    LessonCategory(title: 'Office', count: 26, unit: 'words', imageKey: 'office'),
    LessonCategory(title: 'Hotel', count: 22, unit: 'words', imageKey: 'hotel'),
  ];

  final List<LessonCategory> sentences = const [
    LessonCategory(title: 'Cafe', count: 18, unit: 'phrases', imageKey: 'cafe'),
    LessonCategory(title: 'Supermarket', count: 22, unit: 'phrases', imageKey: 'supermarket'),
    LessonCategory(title: 'Airport', count: 25, unit: 'phrases', imageKey: 'airport'),
    LessonCategory(title: 'Restaurant', count: 20, unit: 'phrases', imageKey: 'restaurant'),
    LessonCategory(title: 'Office', count: 16, unit: 'phrases', imageKey: 'office'),
    LessonCategory(title: 'Hotel', count: 19, unit: 'phrases', imageKey: 'hotel'),
  ];

  String query = '';

  void setQuery(String q) {
    query = q;
    notifyListeners();
  }

  List<LessonCategory> filtered(List<LessonCategory> list) {
    if (query.isEmpty) return list;
    final q = query.toLowerCase();
    return list.where((e) => e.title.toLowerCase().contains(q)).toList();
  }
}
