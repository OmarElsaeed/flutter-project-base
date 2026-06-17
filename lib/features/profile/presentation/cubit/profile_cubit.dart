import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/profile_repository.dart';
import 'profile_state.dart';

/// STUB Cubit mirroring [AuthCubit].
///
/// TODO(team): add `test/features/profile/cubit/profile_cubit_test.dart`
/// (bloc_test) before treating this Cubit as "done" — hard rule 5.
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository) : super(const ProfileState.initial());

  final ProfileRepository _repository;

  Future<void> load() async {
    emit(const ProfileState.loading());
    final result = await _repository.getProfile();
    result.match(
      (failure) => emit(ProfileState.error(failure)),
      (profile) => emit(ProfileState.loaded(profile)),
    );
  }
}
