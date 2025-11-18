import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:sndr/features/wallet/presentation/pages/wallet_page.dart';
import 'package:sndr/routes.dart';

// ---------------
// MOCKS
// ---------------
class MockWalletCubit extends Mock implements WalletCubit {}
class MockAuthCubit extends Mock implements AuthCubit {}

void main() {
  late MockWalletCubit mockWalletCubit;
  late MockAuthCubit mockAuthCubit;

  setUp(() {
    mockWalletCubit = MockWalletCubit();
    mockAuthCubit = MockAuthCubit();

    // Default auth cubit
    when(() => mockAuthCubit.state).thenReturn(AuthInitial());
    when(() => mockAuthCubit.stream).thenAnswer((_) => Stream.empty());
    when(() => mockAuthCubit.logout()).thenAnswer((_) {});

    // Default wallet cubit (initState calls loadWallet())
    when(() => mockWalletCubit.state).thenReturn(WalletInitial());
    when(() => mockWalletCubit.stream).thenAnswer((_) => Stream.empty());
    when(() => mockWalletCubit.loadWallet()).thenAnswer((_) async {});
  });

  // Widget makeTestable() {
  //   return MaterialApp(
  //     routes: Routes.routes,
  //     home: MultiBlocProvider(
  //       providers: [
  //         BlocProvider<AuthCubit>.value(value: mockAuthCubit),
  //         BlocProvider<WalletCubit>.value(value: mockWalletCubit),
  //       ],
  //       child: const WalletPage(),
  //     ),
  //   );
  // }

  Widget makeTestable(Widget child) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: mockAuthCubit),
        BlocProvider<WalletCubit>.value(value: mockWalletCubit),
      ],
      child: MaterialApp(
        routes: Routes.routes,
        home: child,
      ),
    );
  }

  // ==================================================
  // LOADING STATE
  // ==================================================
  testWidgets("shows loading indicator when WalletLoading",
          (tester) async {
        when(() => mockWalletCubit.state).thenReturn(WalletLoading());

        await tester.pumpWidget(makeTestable(WalletPage()));

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      });

  // ==================================================
  // ERROR STATE
  // ==================================================
  testWidgets("shows error message when WalletError", (tester) async {
    when(() => mockWalletCubit.state)
        .thenReturn(WalletError("Something went wrong"));

    await tester.pumpWidget(makeTestable(WalletPage()));

    expect(find.text("Something went wrong"), findsOneWidget);
  });

  // ==================================================
  // SUCCESS WITH BALANCE
  // ==================================================
  testWidgets("shows balance when WalletLoaded", (tester) async {
    when(() => mockWalletCubit.state)
        .thenReturn(WalletLoaded(balance: 12345.50));

    await tester.pumpWidget(makeTestable(WalletPage()));

    // Balance formatted by extension: 12,345.50
    expect(find.text("₱12,345.50"), findsOneWidget);

    // Buttons present
    expect(find.text("VIEW TRANSACTIONS"), findsOneWidget);
    expect(find.text("SEND MONEY"), findsOneWidget);
  });

  // ==================================================
  // TOGGLE BALANCE VISIBILITY
  // ==================================================
  testWidgets("toggles balance visibility when icon pressed",
          (tester) async {
        when(() => mockWalletCubit.state)
            .thenReturn(WalletLoaded(balance: 5000.00));

        await tester.pumpWidget(makeTestable(WalletPage()));

        // Initial visible state
        expect(find.text("₱5,000.00"), findsOneWidget);

        // Tap eye icon
        await tester.tap(find.byIcon(Icons.visibility));
        await tester.pump();

        expect(find.text("₱••••••"), findsOneWidget);
      });

  // ==================================================
  // NAVIGATION: VIEW TRANSACTIONS
  // ==================================================
  testWidgets("tapping VIEW TRANSACTIONS navigates to TxnHistoryPage",
          (tester) async {
        // AuthCubit mock
        when(() => mockAuthCubit.state).thenReturn(AuthInitial());
        when(() => mockAuthCubit.stream).thenAnswer((_) => Stream.empty());
        when(() => mockAuthCubit.logout()).thenAnswer((_) {});

        // WalletCubit default state
        when(() => mockWalletCubit.state)
            .thenReturn(WalletLoaded(balance: 1000));

        // VERY IMPORTANT: stub lifecycle-called methods
        when(() => mockWalletCubit.loadWallet()).thenAnswer((_) async {});
        when(() => mockWalletCubit.loadTransactions()).thenAnswer((_) async {});

        // No stream emissions unless you create them
        when(() => mockWalletCubit.stream).thenAnswer((_) => Stream.empty());

        // Build widget with BOTH cubits available globally
        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider<AuthCubit>.value(value: mockAuthCubit),
              BlocProvider<WalletCubit>.value(value: mockWalletCubit),
            ],
            child: MaterialApp(
              routes: Routes.routes,
              home: const WalletPage(),
            ),
          ),
        );

        await tester.pumpAndSettle();

        // Tap button
        await tester.tap(find.text("VIEW TRANSACTIONS"));
        await tester.pumpAndSettle();

        // Expect TxnHistoryPage
        expect(find.text("Transaction History"), findsOneWidget);
      });

  // ==================================================
  // NAVIGATION: SEND MONEY
  // ==================================================
  testWidgets("tapping SEND MONEY navigates to SendMoneyPage",
          (tester) async {
        when(() => mockWalletCubit.state)
            .thenReturn(WalletLoaded(balance: 1000));

        await tester.pumpWidget(makeTestable(WalletPage()));

        await tester.tap(find.text("SEND MONEY"));
        await tester.pumpAndSettle();

        expect(find.text("Send Money"), findsOneWidget);
      });

  // ==================================================
  // LOGOUT
  // ==================================================
  testWidgets("logout calls AuthCubit.logout and navigates to login",
          (tester) async {
        when(() => mockWalletCubit.state)
            .thenReturn(WalletLoaded(balance: 999));

        await tester.pumpWidget(makeTestable(WalletPage()));

        await tester.tap(find.byIcon(Icons.logout));
        await tester.pumpAndSettle();

        verify(() => mockAuthCubit.logout()).called(1);

        // LoginPage title should appear
        expect(find.text("MyWalletApp"), findsOneWidget);
      });
}
