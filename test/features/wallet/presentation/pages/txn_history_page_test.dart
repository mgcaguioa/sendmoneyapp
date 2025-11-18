import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sndr/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/features/wallet/presentation/pages/txn_history_page.dart';
import 'package:sndr/features/wallet/domain/entities/txn.dart';
import 'package:sndr/routes.dart';

// --------------------
// MOCKS
// --------------------
class MockWalletCubit extends Mock implements WalletCubit {}
class MockAuthCubit extends Mock implements AuthCubit {}

void main() {
  late MockWalletCubit mockWalletCubit;
  late MockAuthCubit mockAuthCubit;

  setUp(() {
    mockWalletCubit = MockWalletCubit();
    mockAuthCubit = MockAuthCubit();

    // Default state for WalletCubit
    when(() => mockWalletCubit.state).thenReturn(WalletInitial());
    when(() => mockWalletCubit.stream).thenAnswer((_) => Stream.empty());

    // AuthCubit default
    when(() => mockAuthCubit.state).thenReturn(AuthInitial());
    when(() => mockAuthCubit.stream).thenAnswer((_) => Stream.empty());

    // initState calls loadTransactions()
    when(() => mockWalletCubit.loadTransactions()).thenAnswer((_) async {});
  });

  Widget makeTestable(Widget child) {
    return MaterialApp(
      routes: Routes.routes,
      home: MultiBlocProvider(
        providers: [
          BlocProvider<WalletCubit>.value(value: mockWalletCubit),
          BlocProvider<AuthCubit>.value(value: mockAuthCubit),
        ],
        child: child,
      ),
    );
  }

  // =====================================================
  // LOADING STATE TEST
  // =====================================================
  testWidgets("shows loading indicator when state is WalletTransactionsLoading",
          (tester) async {
        when(() => mockWalletCubit.state)
            .thenReturn(WalletTransactionsLoading());

        await tester.pumpWidget(makeTestable(const TxnHistoryPage()));

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      });

  // =====================================================
  // ERROR STATE TEST
  // =====================================================
  testWidgets("shows error message when WalletError", (tester) async {
    when(() => mockWalletCubit.state)
        .thenReturn(WalletError("Server error"));

    await tester.pumpWidget(makeTestable(const TxnHistoryPage()));

    expect(find.text("Server error"), findsOneWidget);
  });

  // =====================================================
  // EMPTY STATE TEST
  // =====================================================
  testWidgets("shows empty text when no transactions", (tester) async {
    when(() => mockWalletCubit.state)
        .thenReturn(WalletTransactionsLoaded([]));

    await tester.pumpWidget(makeTestable(const TxnHistoryPage()));

    expect(find.text("No transactions yet."), findsOneWidget);
  });

  // =====================================================
  // SUCCESS LIST TEST
  // =====================================================
  testWidgets("shows list of transactions when WalletTransactionsLoaded",
          (tester) async {
        final txns = [
          TxnEntity(
            id: 1,
            type: "debit",
            amount: 150,
            referenceNo: "REF123",
            createdAt: DateTime(2024, 01, 15),
          ),
        ];

        when(() => mockWalletCubit.state)
            .thenReturn(WalletTransactionsLoaded(txns));

        await tester.pumpWidget(makeTestable(const TxnHistoryPage()));

        expect(find.byType(ListTile), findsOneWidget);

        // Title formatting: "- ₱150.00" (because debit)
        expect(find.text("- ₱150.00"), findsOneWidget);

        // Subtitle reference number
        expect(find.text("Ref: REF123"), findsOneWidget);

        // Date formatted (YYYY-MM-DD)
        expect(find.text("2024-01-15"), findsOneWidget);
      });
}
