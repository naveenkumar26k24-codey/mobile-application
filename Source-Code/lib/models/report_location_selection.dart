class ReportLocationSelection {
  const ReportLocationSelection({
    required this.junctionName,
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  static const sample = ReportLocationSelection(
    junctionName: 'Market Street & 5th Street',
    address: '120 Market Street, San Francisco, CA',
    latitude: 37.7749,
    longitude: -122.4194,
  );

  final String junctionName;
  final String address;
  final double latitude;
  final double longitude;
}
