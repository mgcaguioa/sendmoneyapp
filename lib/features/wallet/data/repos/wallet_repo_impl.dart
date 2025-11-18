import '../../domain/entities/txn.dart';
import '../../domain/repos/wallet_repo.dart';
import '../datasources/wallet_remote_datasource.dart';

class WalletRepoImpl implements WalletRepo {
  final WalletRemoteDataSource remote;

  WalletRepoImpl(this.remote);

  @override
  Future<double> getBalance() async {
    return await remote.fetchBalance();
  }

  @override
  Future<List<TxnEntity>> getTransactions() async {
    return await remote.fetchTransactions();
  }

  @override
  Future<bool> sendMoney(double amount) async {
    return await remote.sendMoney(amount);
  }
}
