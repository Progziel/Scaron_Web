import 'package:elios_app/data/models/reporting/device_report_model.dart';

class ReportingState {
  
  final bool isLoading;
  final String? error;
  final List<Map<String, dynamic>> dailyReports;
  final List<Map<String, dynamic>> monthlyReports;
  final List<Map<String, dynamic>> annualReports;
  final bool isExporting;
  
  // New fields for device reporting
  final List<String> deviceSNList;
  final String? selectedSN;
  final String selectedDate;
  final String selectedType; // 'day', 'month', 'year'
  final List<DeviceReportModel> deviceReports;
  final bool isLoadingDeviceReports;
  
  // ✅ PAGINATION FIELDS
  final int currentPage;
  final int pageSize;
  final bool hasReachedMax;
  final bool isPaginationLoading;

  ReportingState({
    this.isLoading = false,
    this.error,
    this.dailyReports = const [],
    this.monthlyReports = const [],
    this.annualReports = const [],
    this.deviceSNList = const [],
    this.selectedSN,
    String? selectedDate,
    this.selectedType = 'day',
    this.deviceReports = const [],
    this.isLoadingDeviceReports = false,
    // ✅ PAGINATION DEFAULTS
    this.currentPage = 1,
    this.pageSize = 20, // Load 20 items per page
    this.hasReachedMax = false,
    this.isPaginationLoading = false,
    this.isExporting = false
  }) : selectedDate = selectedDate ?? _getCurrentDate();

  static String _getCurrentDate() {
    final now = DateTime.now();
    // Default to full date format (for 'day' type)
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
  
  /// Get formatted date based on report type
  String getFormattedDate() {
    try {
      final dateTime = DateTime.parse(selectedDate);
      
      switch (selectedType) {
        case 'month':
          return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}';
        case 'year':
          return '${dateTime.year}';
        case 'day':
        default:
          return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
      }
    } catch (e) {
      return selectedDate; // Return original if parsing fails
    }
  }

  factory ReportingState.empty() => ReportingState();

  ReportingState copyWith({
    bool? isLoading,
    String? error,
    List<Map<String, dynamic>>? dailyReports,
    List<Map<String, dynamic>>? monthlyReports,
    List<Map<String, dynamic>>? annualReports,
    List<String>? deviceSNList,
    String? selectedSN,
    String? selectedDate,
    String? selectedType,
    List<DeviceReportModel>? deviceReports,
    bool? isLoadingDeviceReports,
    // ✅ PAGINATION PARAMETERS
    int? currentPage,
    int? pageSize,
    bool? hasReachedMax,
    bool? isPaginationLoading,
    bool? isExporting
  }) {
    return ReportingState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      dailyReports: dailyReports ?? this.dailyReports,
      monthlyReports: monthlyReports ?? this.monthlyReports,
      annualReports: annualReports ?? this.annualReports,
      deviceSNList: deviceSNList ?? this.deviceSNList,
      selectedSN: selectedSN ?? this.selectedSN,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedType: selectedType ?? this.selectedType,
      deviceReports: deviceReports ?? this.deviceReports,
      isLoadingDeviceReports: isLoadingDeviceReports ?? this.isLoadingDeviceReports,
      currentPage: currentPage ?? this.currentPage,
      pageSize: pageSize ?? this.pageSize,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isPaginationLoading: isPaginationLoading ?? this.isPaginationLoading,
      isExporting: isExporting ?? this.isExporting,
    );
  }
}
