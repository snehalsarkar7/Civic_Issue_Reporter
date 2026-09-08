import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Supported civic issue categories.
enum CivicCategory {
  pothole,
  brokenStreetlight,
  garbageDump,
  waterLeakage,
  damagedRoad,
  drainageIssue,
  trafficSignal,
  publicPropertyDamage,
  illegalDumping,
  other;

  /// Display name
  String get name {
    switch (this) {
      case CivicCategory.pothole:
        return 'Pothole';
      case CivicCategory.brokenStreetlight:
        return 'Broken Streetlight';
      case CivicCategory.garbageDump:
        return 'Garbage Dump';
      case CivicCategory.waterLeakage:
        return 'Water Leakage';
      case CivicCategory.damagedRoad:
        return 'Damaged Road';
      case CivicCategory.drainageIssue:
        return 'Drainage Issue';
      case CivicCategory.trafficSignal:
        return 'Traffic Signal';
      case CivicCategory.publicPropertyDamage:
        return 'Public Property Damage';
      case CivicCategory.illegalDumping:
        return 'Illegal Dumping';
      case CivicCategory.other:
        return 'Other Issue';
    }
  }

  /// Short description
  String get description {
    switch (this) {
      case CivicCategory.pothole:
        return 'Deep potholes or road craters causing traffic hazards';
      case CivicCategory.brokenStreetlight:
        return 'Non-working, broken, or flickering street lights';
      case CivicCategory.garbageDump:
        return 'Overflowing bins, uncollected waste, or public litter';
      case CivicCategory.waterLeakage:
        return 'Broken pipeline, open main, or clean water loss';
      case CivicCategory.damagedRoad:
        return 'Cracked pavement, surface wear, or missing tiles';
      case CivicCategory.drainageIssue:
        return 'Blocked storm drain, open manhole, or stagnant water';
      case CivicCategory.trafficSignal:
        return 'Defective traffic lights or broken crossing signals';
      case CivicCategory.publicPropertyDamage:
        return 'Damaged bus stops, public benches, or park railings';
      case CivicCategory.illegalDumping:
        return 'Unauthorized construction debris or chemical dumping';
      case CivicCategory.other:
        return 'Any other civic or municipal infrastructure issue';
    }
  }

  /// Distinct icon
  IconData get icon {
    switch (this) {
      case CivicCategory.pothole:
        return Icons.warning_amber_rounded;
      case CivicCategory.brokenStreetlight:
        return Icons.lightbulb_outline_rounded;
      case CivicCategory.garbageDump:
        return Icons.delete_sweep_rounded;
      case CivicCategory.waterLeakage:
        return Icons.water_drop_outlined;
      case CivicCategory.damagedRoad:
        return Icons.remove_road_rounded;
      case CivicCategory.drainageIssue:
        return Icons.waves_rounded;
      case CivicCategory.trafficSignal:
        return Icons.traffic_rounded;
      case CivicCategory.publicPropertyDamage:
        return Icons.domain_disabled_rounded;
      case CivicCategory.illegalDumping:
        return Icons.local_shipping_outlined;
      case CivicCategory.other:
        return Icons.more_horiz_rounded;
    }
  }

  /// Category accent color
  Color get color {
    switch (this) {
      case CivicCategory.pothole:
        return AppColors.catPothole;
      case CivicCategory.brokenStreetlight:
        return AppColors.catStreetlight;
      case CivicCategory.garbageDump:
        return AppColors.catGarbage;
      case CivicCategory.waterLeakage:
        return AppColors.catWater;
      case CivicCategory.damagedRoad:
        return AppColors.catRoad;
      case CivicCategory.drainageIssue:
        return AppColors.catDrainage;
      case CivicCategory.trafficSignal:
        return AppColors.catTraffic;
      case CivicCategory.publicPropertyDamage:
        return AppColors.catProperty;
      case CivicCategory.illegalDumping:
        return AppColors.catDumping;
      case CivicCategory.other:
        return AppColors.catOther;
    }
  }

  /// Safe parser from string
  static CivicCategory fromString(String value) {
    return CivicCategory.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase() || e.toString().split('.').last.toLowerCase() == value.toLowerCase(),
      orElse: () => CivicCategory.other,
    );
  }
}
