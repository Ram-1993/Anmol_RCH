import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'DownloadReportState.dart';

class DownloadReportNotifier extends StateNotifier<DownloadReportState> {
  DownloadReportNotifier() : super(const DownloadReportState());

  Future<void> downloadReport() async {
    state = const DownloadReportState(isLoading: true);

    try {
      // Add your report download API logic here.

      state = const DownloadReportState(isLoading: false);
    } catch (e) {
      state = DownloadReportState(isLoading: false, errorMessage: e.toString());
    }
  }
}
