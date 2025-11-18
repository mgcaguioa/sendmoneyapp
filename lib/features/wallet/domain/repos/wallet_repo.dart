import '../entities/txn.dart';

abstract class WalletRepo {
  Future<double> getBalance();
  Future<bool> sendMoney(double amount);
  Future<List<TxnEntity>> getTransactions();
}
