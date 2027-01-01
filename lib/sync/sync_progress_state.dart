class SyncProgressState {
  final int currentStep;
  final int totalSteps;
  final int innerIndex;
  final int innerTotal;
  final Duration totalElapsed;
  final String currentApiName;
  final String errorMessage;
  final bool isCompleted;
  final List<String> completedApis;

  /// Live running time of the API that is currently executing / just failed.
  final Duration currentApiElapsed;

  SyncProgressState({
    required this.currentStep,
    required this.totalSteps,
    required this.innerIndex,
    required this.innerTotal,
    required this.totalElapsed,
    required this.currentApiName,
    required this.errorMessage,
    required this.isCompleted,
    required this.completedApis,
    this.currentApiElapsed = Duration.zero,
  });


  SyncProgressState copyWith({
    int? currentStep,
    int? totalSteps,
    int? innerIndex,
    int? innerTotal,
    Duration? totalElapsed,
    String? currentApiName,
    String? errorMessage,
    bool? isCompleted,
    List<String>? completedApis,
    Duration? currentApiElapsed,
  }) {
    return SyncProgressState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      innerIndex: innerIndex ?? this.innerIndex,
      innerTotal: innerTotal ?? this.innerTotal,
      // FIXED
      totalElapsed: totalElapsed ?? this.totalElapsed,
      currentApiName: currentApiName ?? this.currentApiName,
      errorMessage: errorMessage ?? this.errorMessage,
      isCompleted: isCompleted ?? this.isCompleted,
      completedApis: completedApis ?? this.completedApis,
      currentApiElapsed: currentApiElapsed ?? this.currentApiElapsed,
    );
  }
}


