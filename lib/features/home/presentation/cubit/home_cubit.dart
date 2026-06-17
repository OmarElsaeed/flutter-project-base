import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/home_repository.dart';
import 'home_state.dart';

/// STUB Cubit mirroring [AuthCubit].
///
/// TODO(team): add `test/features/home/cubit/home_cubit_test.dart` (bloc_test)
/// before treating this Cubit as "done" — hard rule 5.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState.initial());

  final HomeRepository _repository;

  Future<void> load() async {
    emit(const HomeState.loading());
    final result = await _repository.getDashboardStats();
    result.match(
      (failure) => emit(HomeState.error(failure)),
      (stats) => emit(HomeState.loaded(stats)),
    );
  }
}
