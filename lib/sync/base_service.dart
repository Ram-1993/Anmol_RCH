// abstract class BaseService {
//   String get name;
//   int get innerCount;
//   Future<void> execute(int startInnerIndex, void Function(int innerIndex) onProgress);
// }
// // abstract class BaseService<T> {
// //   String get name;
// //   int get innerCount;
// //   Future<T> execute(int startInnerIndex, void Function(int innerIndex) onProgress);
// // }
// abstract class ConditionalService<T> extends BaseService {
//   T? get result;
// }
// List<BaseService> nextServices() => [];

abstract class BaseService {
  /// Display name of API/service
  String get name;

  /// Total number of inner items (used for progress tracking)
  int get innerCount;

  /// Execute service logic.
  ///
  /// [startInnerIndex] → resume support
  /// [onProgress] → must be called after each successful inner step
  ///
  /// IMPORTANT:
  /// - Must call onProgress(innerIndex) after each processed item
  /// - innerIndex should start from 1 to innerCount
  Future<void> execute(
      int startInnerIndex,
      Future<void> Function(int innerIndex) onProgress,
      );

  /// Optional cancellation logic.
  /// Override this if using Dio CancelToken or StreamSubscription.
  void cancel() {}
}

abstract class ConditionalService<T> extends BaseService {
  T? get result;

  /// Return additional services after execute()
  Future<List<BaseService>> nextServices() async => [];
}

// abstract class BaseService {
//   String get name;
//   int get innerCount;
//
//   Future<void> execute(
//       int startInnerIndex, void Function(int innerIndex) onProgress);
// }
//
// abstract class ConditionalService<T> extends BaseService {
//   T? get result;
//
//   /// Make this async so it can depend on execute()
//   Future<List<BaseService>> nextServices() async => [];
// }
