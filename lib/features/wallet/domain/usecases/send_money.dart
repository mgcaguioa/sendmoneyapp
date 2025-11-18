import 'package:sndr/core/errors/failures.dart';
import 'package:sndr/core/usecases/usecase.dart';
import '../repos/wallet_repo.dart';
import 'package:dartz/dartz.dart';

class SendMoney implements UseCase<bool, SendMoneyParams> {
  final WalletRepo repo;

  SendMoney(this.repo);

  @override
  Future<Either<Failure, bool>> call(SendMoneyParams params) async {
    try {
      final success = await repo.sendMoney(params.amount);
      if (!success) return Left(Failure("Failed to send money"));
      return Right(true);
    } catch (e) {
      return Left(Failure("Error sending money"));
    }
  }
}

class SendMoneyParams {
  final double amount;
  SendMoneyParams(this.amount);
}
