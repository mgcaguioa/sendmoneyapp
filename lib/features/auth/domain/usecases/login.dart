import 'package:sndr/core/errors/failures.dart';
import 'package:sndr/core/usecases/usecase.dart';

import '../repos/auth_repo.dart';
import 'package:dartz/dartz.dart';

class Login implements UseCase<bool, LoginParams> {
  final AuthRepo repository;

  Login(this.repository);

  @override
  Future<Either<Failure, bool>> call(LoginParams params) async {
    try {
      final success = await repository.login(params.username, params.password);
      if (!success) return Left(Failure("Invalid username or password"));
      return Right(true);
    } catch (_) {
      return Left(Failure("Login failed"));
    }
  }
}

class LoginParams {
  final String username;
  final String password;

  LoginParams(this.username, this.password);
}
