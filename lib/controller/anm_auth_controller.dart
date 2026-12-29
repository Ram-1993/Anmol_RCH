// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../models/get_anm_auth_res_pojo.dart';
// import '../repository/state_repository.dart';
//
// class AnmAuthController extends StateNotifier<AsyncValue<GetAnmAuthResPojo?>> {
//   final StateRepository repository;
//
//   AnmAuthController(this.repository) : super(const AsyncData(null));
//
//   Future<void> fetchAnmAuth({
//     required String stateCode,
//     required String anmId,
//     required String mobile,
//   }) async {
//     state = const AsyncLoading();
//     try {
//       final result = await repository.getAnmAuthStatus(stateCode: stateCode, anmId: anmId, mobile: mobile);
//       state = AsyncData(result);
//     } catch (e, st) {
//       state = AsyncError(e, st);
//     }
//   }
// }
//
// final authRepositoryProvider = Provider((ref) => StateRepository());
//
// final anmAuthControllerProvider = StateNotifierProvider<AnmAuthController, AsyncValue<GetAnmAuthResPojo?>>((ref) {
//       return AnmAuthController(ref.read(authRepositoryProvider));
//     });
