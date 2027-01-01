import '../models/ReportData.dart';

class DownloadReportState {
  final bool isLoading;
  final String? errorMessage;
  final List<ReportData> reports;

  const DownloadReportState({
    this.isLoading = false,
    this.errorMessage,
    this.reports = const [],
  });
}