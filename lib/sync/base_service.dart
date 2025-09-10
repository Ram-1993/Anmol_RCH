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
  String get name;
  int get innerCount;

  Future<void> execute(
      int startInnerIndex, void Function(int innerIndex) onProgress);
}

abstract class ConditionalService<T> extends BaseService {
  T? get result;

  /// Make this async so it can depend on execute()
  Future<List<BaseService>> nextServices() async => [];
}
