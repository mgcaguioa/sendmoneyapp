import 'package:dartz/dartz.dart';
import 'package:sndr/core/errors/failures.dart';
import 'package:sndr/core/usecases/usecase.dart';
import 'package:sndr/features/wallet/domain/entities/txn.dart';
import 'package:sndr/features/wallet/domain/repos/wallet_repo.dart';

class GetTxnList implements UseCase<List<TxnEntity>, NoParams> {
  final WalletRepo repository;

  GetTxnList(this.repository);

  @override
  Future<Either<Failure, List<TxnEntity>>> call(NoParams params) async {
    try {
      final tx = await repository.getTransactions();
      return Right(tx);
    } catch (_) {
      return Left(Failure("Unable to load transactions"));
    }
  }
}
