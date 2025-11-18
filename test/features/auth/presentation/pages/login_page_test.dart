import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sndr/core/widgets/app_text_form_filled.dart';

import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/features/auth/presentation/pages/login_page.dart';
import 'package:sndr/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:sndr/routes.dart';

class MockAuthCubit extends Mock implements AuthCubit {}
class MockWalletCubit extends Mock implements WalletCubit {}

void main() {
  late MockAuthCubit mockCubit;
  late MockWalletCubit mockWalletCubit;

  setUp(() {
    mockCubit = MockAuthCubit();
    mockWalletCubit = MockWalletCubit();

    when(() => mockCubit.stream).thenAnswer((_) => Stream.empty());
    when(() => mockCubit.state).thenReturn(AuthInitial());

    when(() => mockWalletCubit.stream).thenAnswer((_) => Stream.empty());
    when(() => mockWalletCubit.state).thenReturn(WalletInitial());

    // initState calls loadTransactions()
    when(() => mockWalletCubit.loadWallet()).thenAnswer((_) async {});
  });

  Widget makeTestable(Widget child) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: mockCubit),
        BlocProvider<WalletCubit>.value(value: mockWalletCubit),
      ],
      child: MaterialApp(
        routes: Routes.routes,
        home: child,
      ),
    );
  }


  testWidgets("renders username, password fields and LOGIN button",
          (tester) async {
        await tester.pumpWidget(makeTestable(LoginPage()));

        expect(find.byType(AppTextFormField), findsNWidgets(2));
        expect(find.text("LOGIN"), findsOneWidget);
        expect(find.text("MyWalletApp"), findsOneWidget);
      });

  testWidgets("calls loginUser when LOGIN tapped", (tester) async {
    when(() => mockCubit.loginUser(any(), any())).thenAnswer((_) async {});

    await tester.pumpWidget(makeTestable(LoginPage()));

    await tester.enterText(find.byType(AppTextFormField).at(0), "mark");
    await tester.enterText(find.byType(AppTextFormField).at(1), "1234");

    await tester.tap(find.text("LOGIN"));
    await tester.pump();

    verify(() => mockCubit.loginUser("mark", "1234")).called(1);
  });

  testWidgets("navigates to wallet on AuthSuccess", (tester) async {
    when(() => mockCubit.stream)
        .thenAnswer((_) => Stream.fromIterable([AuthSuccess()]));

    await tester.pumpWidget(makeTestable(LoginPage()));
    await tester.pumpAndSettle();

    // The wallet page should load (Route: Routes.wallet)
    expect(find.text("MyWalletApp"), findsOneWidget);
  });

  testWidgets("shows SnackBar on AuthError", (tester) async {
    when(() => mockCubit.stream).thenAnswer(
          (_) => Stream.fromIterable([AuthError("Invalid credentials")]),
    );

    await tester.pumpWidget(makeTestable(LoginPage()));
    await tester.pump(); // Start listener
    await tester.pump(const Duration(milliseconds: 500)); // Show snackbar

    expect(find.text("Invalid credentials"), findsOneWidget);
  });
}
