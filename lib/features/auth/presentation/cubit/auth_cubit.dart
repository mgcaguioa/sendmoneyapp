import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sndr/features/auth/domain/usecases/login.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final Login login;

  AuthCubit({required this.login}) : super(AuthInitial());

  Future<void> loginUser(String username, String password) async {
    emit(AuthLoading());
    final result = await login(LoginParams(username, password));

    result.fold(
          (failure) => emit(AuthError(failure.message)),
          (_) => emit(AuthSuccess()),
    );
  }

  void logout() {
    emit(AuthInitial());
  }

}
