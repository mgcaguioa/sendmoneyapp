import 'package:sndr/core/errors/failures.dart';
import 'package:sndr/core/usecases/usecase.dart';

import '../repos/wallet_repo.dart';
import 'package:dartz/dartz.dart';

class GetBalance implements UseCase<double, NoParams> {
  final WalletRepo repo;

  GetBalance(this.repo);

  @override
  Future<Either<Failure, double>> call(NoParams params) async {
    try {
      final balance = await repo.getBalance();
      return Right(balance);
    } catch (e) {
      return Left(Failure("Unable to load wallet balance"));
    }
  }
}

