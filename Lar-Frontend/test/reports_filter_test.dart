import 'package:flutter_test/flutter_test.dart';
import 'package:lar/providers/reports_provider.dart';

void main() {
  final reports = [
    _report(
      id: 'fire',
      type: 'Fire',
      status: 'unresolved',
      priority: 'high',
      title: 'Warehouse fire',
      location: 'North Road',
      reporterName: 'Amina',
    ),
    _report(
      id: 'flood',
      type: 'Flood',
      status: 'unresolved',
      priority: 'medium',
      title: 'Flooded street',
      location: 'River Road',
      reporterName: 'Bala',
    ),
    _report(
      id: 'medical',
      type: 'Medical Emergency',
      status: 'in-progress',
      priority: 'low',
      title: 'Medical assistance',
      location: 'Central Clinic',
      reporterName: 'Chong',
    ),
    _report(
      id: 'accident',
      type: 'Accident',
      status: 'resolved',
      priority: 'medium',
      title: 'Vehicle collision',
      location: 'Main Road',
      reporterName: 'Dina',
    ),
    _report(
      id: 'landslide',
      type: 'Landslide',
      status: 'unresolved',
      priority: 'high',
      title: 'Slope collapse',
      location: 'Hill Road',
      reporterName: 'Eli',
    ),
    _report(
      id: 'other',
      type: 'Other',
      status: 'resolved',
      priority: 'low',
      title: 'Other incident',
      location: 'South Road',
      reporterName: 'Fara',
    ),
  ];

  test('filters each incident type and All includes every type', () {
    const types = [
      'Fire',
      'Flood',
      'Medical Emergency',
      'Accident',
      'Landslide',
    ];

    for (final type in types) {
      final filtered = filterReports(
        reports: reports,
        activeTab: 'all',
        incidentType: type,
        priority: 'All',
        searchQuery: '',
      );

      expect(filtered, hasLength(1));
      expect(filtered.single.type, type);
    }

    expect(
      filterReports(
        reports: reports,
        activeTab: 'all',
        incidentType: 'All',
        priority: 'All',
        searchQuery: '',
      ),
      hasLength(reports.length),
    );
  });

  test('category, status, priority, and search filters compose', () {
    final filtered = filterReports(
      reports: reports,
      activeTab: 'unresolved',
      incidentType: 'Fire',
      priority: 'HIGH',
      searchQuery: 'north road',
    );

    expect(filtered, hasLength(1));
    expect(filtered.single.id, 'fire');
  });

  test('existing search matches title, location, category, and reporter', () {
    const searches = {
      'warehouse': 'fire',
      'river road': 'flood',
      'medical emergency': 'medical',
      'dina': 'accident',
    };

    for (final entry in searches.entries) {
      final filtered = filterReports(
        reports: reports,
        activeTab: 'all',
        incidentType: 'All',
        priority: 'All',
        searchQuery: entry.key,
      );

      expect(filtered.map((report) => report.id), [entry.value]);
    }
  });
}

Report _report({
  required String id,
  required String type,
  required String status,
  required String priority,
  required String title,
  required String location,
  required String reporterName,
}) {
  return Report(
    id: id,
    title: title,
    type: type,
    location: location,
    description: '',
    status: status,
    priority: priority,
    reporterName: reporterName,
    reporterIC: '',
    reporterContact: '',
    dateReported: DateTime(2026),
  );
}
