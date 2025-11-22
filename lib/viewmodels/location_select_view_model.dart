import 'package:flutter/foundation.dart';
import '../core/services/location_service.dart';

class LocationSelectViewModel extends ChangeNotifier {
  final LocationService locationService;

  String city = '';
  String query = '';
  List<String> nearby = const [];

  LocationSelectViewModel({required this.locationService});

  Future<void> load() async {
    city = await locationService.getCurrentCity();
    nearby = await locationService.getNearbyContexts();
    notifyListeners();
  }

  void setQuery(String v) {
    query = v;
    notifyListeners();
  }

  List<String> suggestions() {
    final src = nearby;
    if (query.isEmpty) return src;
    final q = query.toLowerCase();
    return src.where((e) => e.toLowerCase().contains(q)).toList();
  }
}
