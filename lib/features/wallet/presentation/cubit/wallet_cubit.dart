import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sndr/core/usecases/usecase.dart';
import 'package:sndr/features/wallet/domain/entities/txn.dart';
import 'package:sndr/features/wallet/domain/usecases/get_balance.dart';
import 'package:sndr/features/wallet/domain/usecases/get_txn_list.dart';
import 'package:sndr/features/wallet/domain/usecases/send_money.dart';

part 'wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  final GetBalance getBalance;
  final SendMoney sendMoney;
  final GetTxnList getTransactions;

  WalletCubit({
    required this.getBalance,
    required this.sendMoney,
    required this.getTransactions,
  }) : super(WalletInitial());

  Future<void> loadWallet() async {
    emit(WalletLoading());

    final result = await getBalance(NoParams());

    result.fold(
      (failure) => emit(WalletError(failure.message)),
      (balance) => emit(WalletLoaded(balance: balance)),
    );
  }

  Future<void> submitMoney(double amount) async {
    emit(WalletLoading());

    final result = await sendMoney(SendMoneyParams(amount));

    result.fold(
      (failure) => emit(WalletError(failure.message)),
      (_) => emit(WalletSuccess()),
    );
  }

  Future<void> loadTransactions() async {
    emit(WalletTransactionsLoading());
    final result = await getTransactions(NoParams());

    result.fold(
      (failure) => emit(WalletError(failure.message)),
      (list) => emit(WalletTransactionsLoaded(list)),
    );
  }
}
