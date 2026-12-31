import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/polling/polling_station_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/responsive_layout.dart';

class PollingStationScreen extends StatefulWidget {
  const PollingStationScreen({super.key});

  @override
  State<PollingStationScreen> createState() => _PollingStationScreenState();
}

class _PollingStationScreenState extends State<PollingStationScreen> {
  final _service = PollingStationService();
  final _searchController = TextEditingController();

  List<PollingStation> _stations = [];
  bool _locationGranted = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _search('');
  }

  Future<void> _search(String query) async {
    setState(() => _isLoading = true);
    final results = await _service.searchStations(query);
    if (!mounted) return;
    setState(() {
      _stations = results;
      _isLoading = false;
    });
  }

  Future<void> _enableLocation() async {
    final granted = await _service.requestLocationPermission();
    if (!mounted) return;
    setState(() => _locationGranted = granted);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          granted
              ? 'Location permission enabled for nearby booth search'
              : 'Location permission denied',
        ),
      ),
    );
  }

  Future<void> _copyOfficialLink() async {
    await Clipboard.setData(const ClipboardData(text: PollingStationService.officialSearchUrl));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Official polling station search link copied')),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Polling Station Search')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Location Permission Card
              AppCard(
                child: Row(
                  children: [
                    Icon(
                      _locationGranted ? Icons.my_location_rounded : Icons.location_searching_rounded,
                      color: _locationGranted ? Colors.green : primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _locationGranted ? 'Location Enabled' : 'Find Nearest Polling Booth',
                            style: theme.textTheme.titleMedium,
                          ),
                          Text(
                            _locationGranted
                                ? 'Showing verified booths near your area'
                                : 'Allow location access to sort booths by distance',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    if (!_locationGranted)
                      TextButton(
                        onPressed: _enableLocation,
                        child: const Text('Allow'),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Search Field
              TextField(
                controller: _searchController,
                onChanged: _search,
                decoration: const InputDecoration(
                  labelText: 'Search by booth, area, or constituency',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 20),

              Text('Verified Polling Booths', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),

              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else if (_stations.isEmpty)
                const AppCard(
                  child: Text('No matching polling stations found. Try another search term.'),
                )
              else
                ..._stations.map(
                  (station) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: primary.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  station.boothNumber,
                                  style: theme.textTheme.labelLarge?.copyWith(color: primary),
                                ),
                              ),
                              const Spacer(),
                              if (station.isVerified)
                                const Row(
                                  children: [
                                    Icon(Icons.verified_rounded, size: 16, color: Colors.green),
                                    SizedBox(width: 4),
                                    Text('Verified', style: TextStyle(color: Colors.green, fontSize: 12)),
                                  ],
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(station.name, style: theme.textTheme.titleMedium),
                          const SizedBox(height: 2),
                          Text(station.address, style: theme.textTheme.bodyMedium),
                          Text(station.constituency, style: theme.textTheme.bodySmall),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.accessible_forward_rounded, size: 16, color: primary),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(station.accessibility, style: theme.textTheme.bodySmall),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 16),
              PrimaryButton(
                label: 'Copy Official ECI Booth Search Link',
                icon: Icons.open_in_new_rounded,
                onPressed: _copyOfficialLink,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
