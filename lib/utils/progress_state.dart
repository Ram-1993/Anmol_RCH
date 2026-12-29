import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class ProgressState {
  final int completed;
  final int total;
  final double progress;

  ProgressState({
    required this.completed,
    required this.total,
  }) : progress = total == 0 ? 0 : completed / total;

  ProgressState copyWith({int? completed, int? total}) {
    return ProgressState(
      completed: completed ?? this.completed,
      total: total ?? this.total,
    );
  }
}

final progressProvider = StateProvider<ProgressState>((ref) {
  return ProgressState(completed: 0, total: 0);
});
