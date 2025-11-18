import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

import 'package:sndr/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:sndr/features/wallet/domain/usecases/get_balance.dart';
import 'package:sndr/features/wallet/domain/usecases/get_txn_list.dart';
import 'package:sndr/features/wallet/domain/usecases/send_money.dart';
import 'package:sndr/features/wallet/domain/entities/txn.dart';
import 'package:sndr/core/errors/failures.dart';
import 'package:sndr/core/usecases/usecase.dart';

// --------------------
// MOCKS
// --------------------
class MockGetBalance extends Mock implements GetBalance {}
class MockSendMoney extends Mock implements SendMoney {}
class MockGetTxnList extends Mock implements GetTxnList {}

void main() {
  late MockGetBalance mockGetBalance;
  late MockSendMoney mockSendMoney;
  late MockGetTxnList mockGetTxnList;

  late WalletCubit cubit;

  // Needed by mocktail for custom params
  setUpAll(() {
    registerFallbackValue(NoParams());
    registerFallbackValue(SendMoneyParams(0));
  });

  setUp(() {
    mockGetBalance = MockGetBalance();
    mockSendMoney = MockSendMoney();
    mockGetTxnList = MockGetTxnList();

    cubit = WalletCubit(
      getBalance: mockGetBalance,
      sendMoney: mockSendMoney,
      getTransactions: mockGetTxnList,
    );
  });

  tearDown(() {
    cubit.close();
  });

  group('WalletCubit', () {

    // ==============================================================
    // loadWallet()
    // ==============================================================
    blocTest<WalletCubit, WalletState>(
      "emits [WalletLoading, WalletLoaded] when loadWallet succeeds",
      build: () {
        when(() => mockGetBalance(any()))
            .thenAnswer((_) async => const Right(5000.0));
        return cubit;
      },
      act: (cubit) => cubit.loadWallet(),
      expect: () => [
        WalletLoading(),
        WalletLoaded(balance: 5000.0),
      ],
      verify: (_) {
        verify(() => mockGetBalance(any())).called(1);
      },
    );

    blocTest<WalletCubit, WalletState>(
      "emits [WalletLoading, WalletError] when loadWallet fails",
      build: () {
        when(() => mockGetBalance(any()))
            .thenAnswer((_) async => Left(Failure("Network error")));
        return cubit;
      },
      act: (cubit) => cubit.loadWallet(),
      expect: () => [
        WalletLoading(),
        WalletError("Network error"),
      ],
    );

    // ==============================================================
    // submitMoney()
    // ==============================================================
    blocTest<WalletCubit, WalletState>(
      "emits [WalletLoading, WalletSuccess] when submitMoney succeeds",
      build: () {
        when(() => mockSendMoney(any()))
            .thenAnswer((_) async => const Right(true));
        return cubit;
      },
      act: (cubit) => cubit.submitMoney(120),
      expect: () => [
        WalletLoading(),
        WalletSuccess(),
      ],
      verify: (_) {
        verify(() => mockSendMoney(any())).called(1);
      },
    );

    blocTest<WalletCubit, WalletState>(
      "emits [WalletLoading, WalletError] when submitMoney fails",
      build: () {
        when(() => mockSendMoney(any()))
            .thenAnswer((_) async => Left(Failure("Insufficient funds")));
        return cubit;
      },
      act: (cubit) => cubit.submitMoney(120),
      expect: () => [
        WalletLoading(),
        WalletError("Insufficient funds"),
      ],
    );

    // ==============================================================
    // loadTransactions()
    // ==============================================================
    final mockTxns = [
      TxnEntity(
        id: 1,
        type: "debit",
        amount: 500,
        referenceNo: "REF123",
        createdAt: DateTime(2024),
      ),
    ];

    blocTest<WalletCubit, WalletState>(
      "emits [WalletTransactionsLoading, WalletTransactionsLoaded] when loadTransactions succeeds",
      build: () {
        when(() => mockGetTxnList(any()))
            .thenAnswer((_) async => Right(mockTxns));
        return cubit;
      },
      act: (cubit) => cubit.loadTransactions(),
      expect: () => [
        WalletTransactionsLoading(),
        WalletTransactionsLoaded(mockTxns),
      ],
      verify: (_) {
        verify(() => mockGetTxnList(any())).called(1);
      },
    );

    blocTest<WalletCubit, WalletState>(
      "emits [WalletTransactionsLoading, WalletError] when loadTransactions fails",
      build: () {
        when(() => mockGetTxnList(any()))
            .thenAnswer((_) async => Left(Failure("Server error")));
        return cubit;
      },
      act: (cubit) => cubit.loadTransactions(),
      expect: () => [
        WalletTransactionsLoading(),
        WalletError("Server error"),
      ],
    );

  });
}
