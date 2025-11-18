part of 'wallet_cubit.dart';

abstract class WalletState extends Equatable {
  @override
  List<Object?> get props => [];
}

class WalletInitial extends WalletState {}

class WalletLoading extends WalletState {}

class WalletLoaded extends WalletState {
  final double balance;

  WalletLoaded({required this.balance});

  @override
  List<Object?> get props => [balance];
}

class WalletSuccess extends WalletState {}

class WalletError extends WalletState {
  final String message;

  WalletError(this.message);

  @override
  List<Object?> get props => [message];
}

class WalletTransactionsLoading extends WalletState {}

class WalletTransactionsLoaded extends WalletState {
  final List<TxnEntity> transactions;

  WalletTransactionsLoaded(this.transactions);

  @override
  List<Object?> get props => [transactions];
}
