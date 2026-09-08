import '../../domain/entities/civic_category.dart';
import '../../domain/entities/civic_report.dart';
import '../../domain/entities/report_status.dart';
import '../../domain/entities/status_update.dart';
import '../../domain/repositories/report_repository.dart';

/// Seed data service to populate realistic sample civic reports for testing and demonstration.
class SeedDataService {
  final ReportRepository _repository;

  SeedDataService(this._repository);

  static List<CivicReport> getSampleReports() {
    final now = DateTime.now();

    return [
      CivicReport(
        id: 'CIV-${now.year}-004281',
        category: CivicCategory.pothole,
        title: 'Dangerous Pothole on Tonk Main Road',
        description:
            'A wide and deep pothole has formed near the metro pillar #114. Vehicles are violently swerving to avoid it, creating severe risk for two-wheelers during rush hours.',
        additionalNotes: 'Approximately 2 feet wide and 6 inches deep.',
        imagePaths: [],
        latitude: 26.8924,
        longitude: 75.8073,
        address: 'Tonk Road, Bapu Nagar, Jaipur, Rajasthan',
        status: ReportStatus.inProgress,
        createdAt: now.subtract(const Duration(days: 2, hours: 4)),
        updatedAt: now.subtract(const Duration(hours: 3)),
        statusHistory: [
          StatusUpdate(
            status: ReportStatus.submitted,
            note: 'Report received and registered by citizen.',
            timestamp: now.subtract(const Duration(days: 2, hours: 4)),
          ),
          StatusUpdate(
            status: ReportStatus.underReview,
            note: 'Inspected by Municipal Ward Inspector.',
            timestamp: now.subtract(const Duration(days: 1, hours: 8)),
          ),
          StatusUpdate(
            status: ReportStatus.assigned,
            note: 'Assigned to Road Maintenance Crew Unit #3.',
            timestamp: now.subtract(const Duration(days: 1)),
          ),
          StatusUpdate(
            status: ReportStatus.inProgress,
            note: 'Bitumen and asphalt patching crew on site.',
            timestamp: now.subtract(const Duration(hours: 3)),
          ),
        ],
      ),
      CivicReport(
        id: 'CIV-${now.year}-005192',
        category: CivicCategory.brokenStreetlight,
        title: 'Non-functional Streetlights in Sector 4',
        description:
            'Three consecutive street light fixtures are completely dark at night near the public park perimeter. The area is pitch dark and unsafe for pedestrians after 7 PM.',
        additionalNotes: 'Pole numbers SL-402, SL-403, and SL-404.',
        imagePaths: [],
        latitude: 26.8529,
        longitude: 75.8242,
        address: 'Sector 4, Malviya Nagar, Jaipur, Rajasthan',
        status: ReportStatus.assigned,
        createdAt: now.subtract(const Duration(days: 3, hours: 6)),
        updatedAt: now.subtract(const Duration(days: 1, hours: 2)),
        statusHistory: [
          StatusUpdate(
            status: ReportStatus.submitted,
            note: 'Report submitted by local resident.',
            timestamp: now.subtract(const Duration(days: 3, hours: 6)),
          ),
          StatusUpdate(
            status: ReportStatus.underReview,
            note: 'Electrical sub-station confirmed fixture fault.',
            timestamp: now.subtract(const Duration(days: 2)),
          ),
          StatusUpdate(
            status: ReportStatus.assigned,
            note: 'Work order dispatched to Urban Lighting Agency.',
            timestamp: now.subtract(const Duration(days: 1, hours: 2)),
          ),
        ],
      ),
      CivicReport(
        id: 'CIV-${now.year}-006310',
        category: CivicCategory.garbageDump,
        title: 'Overflowing Community Trash Bins',
        description:
            'Community garbage bins at the market corner have not been emptied for 4 days. Waste is spilling onto the roadway attracting stray animals and creating foul odor.',
        additionalNotes: 'Near City Fresh Grocers corner.',
        imagePaths: [],
        latitude: 26.8972,
        longitude: 75.8285,
        address: 'Gali No. 3, Raja Park, Jaipur, Rajasthan',
        status: ReportStatus.submitted,
        createdAt: now.subtract(const Duration(hours: 5)),
        updatedAt: now.subtract(const Duration(hours: 5)),
        statusHistory: [
          StatusUpdate(
            status: ReportStatus.submitted,
            note: 'Report submitted and queued for sanitization review.',
            timestamp: now.subtract(const Duration(hours: 5)),
          ),
        ],
      ),
      CivicReport(
        id: 'CIV-${now.year}-003984',
        category: CivicCategory.waterLeakage,
        title: 'Clean Drinking Water Pipe Burst',
        description:
            'A high-pressure municipal water main has cracked under the sidewalk. Fresh water is flooding the street and creating soil erosion under the road pavement.',
        additionalNotes: 'Urgent attention required to prevent water wastage.',
        imagePaths: [],
        latitude: 26.9080,
        longitude: 75.7990,
        address: 'Subhash Marg, C-Scheme, Jaipur, Rajasthan',
        status: ReportStatus.resolved,
        createdAt: now.subtract(const Duration(days: 5)),
        updatedAt: now.subtract(const Duration(days: 1)),
        statusHistory: [
          StatusUpdate(
            status: ReportStatus.submitted,
            note: 'Urgent water leakage reported.',
            timestamp: now.subtract(const Duration(days: 5)),
          ),
          StatusUpdate(
            status: ReportStatus.underReview,
            note: 'Verified as 6-inch distribution main leak.',
            timestamp: now.subtract(const Duration(days: 4, hours: 18)),
          ),
          StatusUpdate(
            status: ReportStatus.assigned,
            note: 'Water Board Emergency Pipeline Repair team assigned.',
            timestamp: now.subtract(const Duration(days: 4)),
          ),
          StatusUpdate(
            status: ReportStatus.inProgress,
            note: 'Excavation and pipe joint replacement conducted.',
            timestamp: now.subtract(const Duration(days: 2)),
          ),
          StatusUpdate(
            status: ReportStatus.resolved,
            note: 'Pipe sealed, pressure tested, and pavement restored.',
            timestamp: now.subtract(const Duration(days: 1)),
          ),
        ],
      ),
      CivicReport(
        id: 'CIV-${now.year}-007145',
        category: CivicCategory.drainageIssue,
        title: 'Clogged Storm Drain & Open Manhole',
        description:
            'Storm water drain is fully blocked with silt and debris. The concrete manhole lid is cracked and partially displaced, posing an imminent fall hazard for pedestrians.',
        additionalNotes: 'Located directly across the primary school gate.',
        imagePaths: [],
        latitude: 26.9048,
        longitude: 75.7483,
        address: 'Amrapali Marg, Vaishali Nagar, Jaipur, Rajasthan',
        status: ReportStatus.underReview,
        createdAt: now.subtract(const Duration(days: 1, hours: 3)),
        updatedAt: now.subtract(const Duration(hours: 12)),
        statusHistory: [
          StatusUpdate(
            status: ReportStatus.submitted,
            note: 'Safety hazard report logged.',
            timestamp: now.subtract(const Duration(days: 1, hours: 3)),
          ),
          StatusUpdate(
            status: ReportStatus.underReview,
            note: 'Sanitation engineer scheduled for on-site assessment.',
            timestamp: now.subtract(const Duration(hours: 12)),
          ),
        ],
      ),
    ];
  }

  /// Seeds sample reports if the database is currently empty or upon explicit request.
  Future<void> seedIfEmpty() async {
    final existing = await _repository.getReports();
    if (existing.isEmpty) {
      await seedSampleReports();
    }
  }

  /// Explicitly inserts sample reports into repository.
  Future<void> seedSampleReports() async {
    final samples = getSampleReports();
    for (final report in samples) {
      await _repository.createReport(report);
    }
  }
}
