import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/utils/id_generator.dart';
import '../../domain/entities/civic_category.dart';
import '../../domain/entities/civic_report.dart';
import '../../domain/entities/report_status.dart';
import '../../domain/entities/status_update.dart';
import '../../services/auth/auth_service.dart';
import '../../services/camera/camera_service.dart';
import '../../services/location/location_service.dart';
import '../../services/storage/storage_service.dart';
import 'auth_controller.dart';
import 'providers.dart';

/// Form state for the 5-step report creation process.
class CreateReportState {
  final int currentStep;
  final CivicCategory? category;
  final List<String> tempImagePaths;
  final double? latitude;
  final double? longitude;
  final String address;
  final bool isLocating;
  final String? locationError;
  final String title;
  final String description;
  final String? additionalNotes;
  final bool isSubmitting;
  final String? submissionError;
  final CivicReport? createdReport;

  const CreateReportState({
    this.currentStep = 0,
    this.category,
    this.tempImagePaths = const [],
    this.latitude,
    this.longitude,
    this.address = '',
    this.isLocating = false,
    this.locationError,
    this.title = '',
    this.description = '',
    this.additionalNotes,
    this.isSubmitting = false,
    this.submissionError,
    this.createdReport,
  });

  bool get isStep0Valid => category != null;
  bool get isStep1Valid => tempImagePaths.isNotEmpty;
  bool get isStep2Valid => latitude != null && longitude != null && address.isNotEmpty;
  bool get isStep3Valid => title.trim().isNotEmpty && description.trim().length >= 10;

  bool isStepValid(int step) {
    switch (step) {
      case 0:
        return isStep0Valid;
      case 1:
        return isStep1Valid;
      case 2:
        return isStep2Valid;
      case 3:
        return isStep3Valid;
      case 4:
        return isStep0Valid && isStep1Valid && isStep2Valid && isStep3Valid;
      default:
        return false;
    }
  }

  CreateReportState copyWith({
    int? currentStep,
    CivicCategory? category,
    List<String>? tempImagePaths,
    double? latitude,
    double? longitude,
    String? address,
    bool? isLocating,
    String? locationError,
    String? title,
    String? description,
    String? additionalNotes,
    bool? isSubmitting,
    String? submissionError,
    CivicReport? createdReport,
  }) {
    return CreateReportState(
      currentStep: currentStep ?? this.currentStep,
      category: category ?? this.category,
      tempImagePaths: tempImagePaths ?? this.tempImagePaths,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      isLocating: isLocating ?? this.isLocating,
      locationError: locationError,
      title: title ?? this.title,
      description: description ?? this.description,
      additionalNotes: additionalNotes ?? this.additionalNotes,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      submissionError: submissionError,
      createdReport: createdReport ?? this.createdReport,
    );
  }
}

final createReportControllerProvider =
    StateNotifierProvider.autoDispose<CreateReportController, CreateReportState>((ref) {
  final cameraService = ref.watch(cameraServiceProvider);
  final locationService = ref.watch(locationServiceProvider);
  final storageService = ref.watch(storageServiceProvider);
  final repository = ref.watch(reportRepositoryProvider);
  final authUser = ref.watch(authControllerProvider).user;

  return CreateReportController(
    cameraService: cameraService,
    locationService: locationService,
    storageService: storageService,
    repository: repository,
    reporter: authUser,
  );
});

class CreateReportController extends StateNotifier<CreateReportState> {
  final CameraService _cameraService;
  final LocationService _locationService;
  final StorageService _storageService;
  final dynamic _repository;
  final AuthUser? _reporter;

  CreateReportController({
    required CameraService cameraService,
    required LocationService locationService,
    required StorageService storageService,
    required dynamic repository,
    AuthUser? reporter,
  })  : _cameraService = cameraService,
        _locationService = locationService,
        _storageService = storageService,
        _repository = repository,
        _reporter = reporter,
        super(const CreateReportState()) {
    // Automatically initialize location fetch in background
    fetchCurrentLocation();
  }

  void setStep(int step) {
    if (step >= 0 && step <= 4) {
      state = state.copyWith(currentStep: step);
    }
  }

  void nextStep() {
    if (state.currentStep < 4) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void selectCategory(CivicCategory category) {
    state = state.copyWith(category: category);
  }

  // Camera & Gallery Actions
  Future<String?> capturePhoto() async {
    if (state.tempImagePaths.length >= CameraService.maxImagesPerReport) {
      return 'Maximum 5 photos allowed.';
    }
    final result = await _cameraService.capturePhoto();
    if (result.isSuccess && result.paths.isNotEmpty) {
      final updated = List<String>.from(state.tempImagePaths)..addAll(result.paths);
      state = state.copyWith(tempImagePaths: updated);
      return null;
    }
    return result.error;
  }

  Future<String?> pickFromGallery() async {
    final result = await _cameraService.pickFromGallery(
      currentCount: state.tempImagePaths.length,
    );
    if (result.isSuccess && result.paths.isNotEmpty) {
      final updated = List<String>.from(state.tempImagePaths)..addAll(result.paths);
      state = state.copyWith(tempImagePaths: updated);
      return null;
    }
    return result.error;
  }

  void removeImage(int index) {
    if (index >= 0 && index < state.tempImagePaths.length) {
      final updated = List<String>.from(state.tempImagePaths)..removeAt(index);
      state = state.copyWith(tempImagePaths: updated);
    }
  }

  // Location Actions
  Future<void> fetchCurrentLocation() async {
    state = state.copyWith(isLocating: true, locationError: null);
    try {
      final loc = await _locationService.getCurrentLocation();
      state = state.copyWith(
        latitude: loc.latitude,
        longitude: loc.longitude,
        address: loc.address,
        isLocating: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLocating: false,
        locationError: 'Failed to obtain GPS location. Using default center.',
        latitude: CivicLocation.defaultFallback.latitude,
        longitude: CivicLocation.defaultFallback.longitude,
        address: CivicLocation.defaultFallback.address,
      );
    }
  }

  void updateLocationManually({
    required double latitude,
    required double longitude,
    required String address,
  }) {
    state = state.copyWith(
      latitude: latitude,
      longitude: longitude,
      address: address,
    );
  }

  // Description inputs
  void setTitle(String title) {
    state = state.copyWith(title: title);
  }

  void setDescription(String description) {
    state = state.copyWith(description: description);
  }

  void setAdditionalNotes(String? notes) {
    state = state.copyWith(additionalNotes: notes);
  }

  // Submission
  Future<CivicReport?> submitReport() async {
    if (state.category == null) {
      state = state.copyWith(submissionError: 'Please select an issue category.');
      return null;
    }

    if (state.description.trim().length < 10) {
      state = state.copyWith(
          submissionError: 'Please provide a descriptive explanation (at least 10 characters).');
      return null;
    }

    state = state.copyWith(isSubmitting: true, submissionError: null);

    try {
      final now = DateTime.now();
      final reportId = IdGenerator.generateReportId(date: now);

      // Permanently copy temporary images to application storage folder: civic_reports/{reportId}/
      final savedImagePaths = await _storageService.copyImagesToReportStorage(
        reportId: reportId,
        sourceFilePaths: state.tempImagePaths,
      );

      final report = CivicReport(
        id: reportId,
        category: state.category!,
        title: state.title.trim().isNotEmpty
            ? state.title.trim()
            : '${state.category!.name} issue at ${state.address.split(',').first}',
        description: state.description.trim(),
        additionalNotes: state.additionalNotes?.trim().isNotEmpty == true
            ? state.additionalNotes!.trim()
            : null,
        imagePaths: savedImagePaths,
        latitude: state.latitude ?? CivicLocation.defaultFallback.latitude,
        longitude: state.longitude ?? CivicLocation.defaultFallback.longitude,
        address: state.address.isNotEmpty
            ? state.address
            : CivicLocation.defaultFallback.address,
        status: ReportStatus.submitted,
        createdAt: now,
        updatedAt: now,
        reporterId: _reporter?.uid,
        reporterName: _reporter?.displayName,
        reporterEmail: _reporter?.email,
        statusHistory: [
          StatusUpdate(
            status: ReportStatus.submitted,
            note: 'Report submitted by citizen via mobile app.',
            timestamp: now,
          ),
        ],
      );

      await _repository.createReport(report);

      state = state.copyWith(
        isSubmitting: false,
        createdReport: report,
      );

      return report;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        submissionError: 'Something went wrong while saving your report. Please try again.',
      );
      return null;
    }
  }
}
