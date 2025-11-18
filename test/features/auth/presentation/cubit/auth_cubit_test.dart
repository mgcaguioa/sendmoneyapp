import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/features/auth/domain/usecases/login.dart';
import 'package:sndr/core/errors/failures.dart';

class MockLogin extends Mock implements Login {}

void main() {
  late MockLogin mockLogin;

  setUpAll(() {
    registerFallbackValue(LoginParams("", ""));
  });

  setUp(() {
    mockLogin = MockLogin();
  });

  group('AuthCubit Tests', () {
    blocTest<AuthCubit, AuthState>(
      "emits [AuthLoading, AuthSuccess] when login succeeds",
      build: () {
        when(() => mockLogin(any()))
            .thenAnswer((_) async => const Right(true));

        return AuthCubit(login: mockLogin);
      },
      act: (cubit) => cubit.loginUser("user", "1234"),
      expect: () => [
        AuthLoading(),
        AuthSuccess(),
      ],
      verify: (_) {
        verify(() => mockLogin(any())).called(1);
      },
    );

    blocTest<AuthCubit, AuthState>(
      "emits [AuthLoading, AuthError] when login fails",
      build: () {
        when(() => mockLogin(any()))
            .thenAnswer((_) async => Left(Failure("Invalid creds")));
        return AuthCubit(login: mockLogin);
      },
      act: (cubit) => cubit.loginUser("user", "wrong"),
      expect: () => [
        AuthLoading(),
        AuthError("Invalid creds"),
      ],
    );
  });
}
