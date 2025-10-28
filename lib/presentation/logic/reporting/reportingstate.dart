class ReportingState {
  final bool isLoading;
  final String? error;
  final List<Map<String, dynamic>> dailyReports;
  final List<Map<String, dynamic>> monthlyReports;
  final List<Map<String, dynamic>> annualReports;

  ReportingState({
    this.isLoading = false,
    this.error,
    this.dailyReports = const [],
    this.monthlyReports = const [],
    this.annualReports = const [],
  });

  factory ReportingState.empty() => ReportingState();

  ReportingState copyWith({
    bool? isLoading,
    String? error,
    List<Map<String, dynamic>>? dailyReports,
    List<Map<String, dynamic>>? monthlyReports,
    List<Map<String, dynamic>>? annualReports,
  }) {
    return ReportingState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      dailyReports: dailyReports ?? this.dailyReports,
      monthlyReports: monthlyReports ?? this.monthlyReports,
      annualReports: annualReports ?? this.annualReports,
    );
  }
}
