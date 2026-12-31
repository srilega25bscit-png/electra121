class PollingStation {
  final String boothNumber;
  final String name;
  final String address;
  final String constituency;
  final String accessibility;
  final bool isVerified;

  const PollingStation({
    required this.boothNumber,
    required this.name,
    required this.address,
    required this.constituency,
    required this.accessibility,
    this.isVerified = true,
  });
}

/// Handles polling station search, location permission state,
/// and official booth verification data.
class PollingStationService {
  static const String officialSearchUrl = 'https://electoralsearch.eci.gov.in/pollingstation';

  static const List<PollingStation> _sampleStations = [
    PollingStation(
      boothNumber: 'Booth #104',
      name: 'Government High School, Central Hall',
      address: '14 MG Road, Ward 12',
      constituency: 'Central Assembly Constituency',
      accessibility: 'Ramp, Wheelchair & Priority Queue',
    ),
    PollingStation(
      boothNumber: 'Booth #218',
      name: 'Municipal Community Center',
      address: '42 Park Avenue, Sector 4',
      constituency: 'North Assembly Constituency',
      accessibility: 'Ramp & Braille Signage',
    ),
    PollingStation(
      boothNumber: 'Booth #305',
      name: 'Civic Primary School, Block B',
      address: '8 Lake View Street, South Zone',
      constituency: 'South Assembly Constituency',
      accessibility: 'Wheelchair & Drinking Water',
    ),
  ];

  Future<bool> requestLocationPermission() async {
    // Hook for geolocator / permission_handler on Android.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return true;
  }

  Future<List<PollingStation>> searchStations(String query) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return _sampleStations;

    return _sampleStations.where((station) {
      return station.name.toLowerCase().contains(q) ||
          station.address.toLowerCase().contains(q) ||
          station.constituency.toLowerCase().contains(q) ||
          station.boothNumber.toLowerCase().contains(q);
    }).toList();
  }
}
