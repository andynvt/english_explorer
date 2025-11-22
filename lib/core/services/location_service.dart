class LocationService {
  Future<String> getCurrentCity() async {
    return 'San Francisco';
  }

  Future<List<String>> getNearbyContexts() async {
    return ['Cafe', 'Restaurant', 'Office', 'Supermarket', 'Airport'];
  }
}
