// lib/sync/sync_notifier.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sync_coordinator.dart';

class SyncProgressState {
  final int currentStep;
  final int totalSteps;
  final int innerIndex;
  final int innerTotal;
  final String currentApiName;
  final bool isCompleted;

  SyncProgressState({
    required this.currentStep,
    required this.totalSteps,
    required this.innerIndex,
    required this.innerTotal,
    required this.currentApiName,
    this.isCompleted = false,
  });

  SyncProgressState copyWith({
    int? currentStep,
    int? totalSteps,
    int? innerIndex,
    int? innerTotal,
    String? currentApiName,
    bool? isCompleted,
  }) {
    return SyncProgressState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      innerIndex: innerIndex ?? this.innerIndex,
      innerTotal: innerTotal ?? this.innerTotal,
      currentApiName: currentApiName ?? this.currentApiName,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

