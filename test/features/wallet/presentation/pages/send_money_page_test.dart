import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sndr/features/wallet/presentation/pages/send_money_page.dart';
import 'package:sndr/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/routes.dart';

class MockWalletCubit extends Mock implements WalletCubit {}
class MockAuthCubit extends Mock implements AuthCubit {}

void main() {
  late MockWalletCubit mockWalletCubit;
  late MockAuthCubit mockAuthCubit;

  setUp(() {
    mockWalletCubit = MockWalletCubit();
    mockAuthCubit = MockAuthCubit();

    // Needed because BlocListener reads cubit.stream
    when(() => mockWalletCubit.stream)
        .thenAnswer((_) => Stream.empty());
    when(() => mockWalletCubit.state)
        .thenReturn(WalletInitial());
  });

  Widget makeTestable() {
    return MaterialApp(
      routes: Routes.routes,
      home: MultiBlocProvider(
        providers: [
          BlocProvider<WalletCubit>.value(value: mockWalletCubit),
          BlocProvider<AuthCubit>.value(value: mockAuthCubit),
        ],
        child: const SendMoneyPage(),
      ),
    );
  }

  testWidgets("renders amount TextField and SEND button",
          (tester) async {
        await tester.pumpWidget(makeTestable());

        expect(find.byType(TextField), findsOneWidget);
        expect(find.text("SEND"), findsOneWidget);
      });

  testWidgets("calls cubit.submitMoney when SEND is tapped",
          (tester) async {
        when(() =>
            mockWalletCubit.submitMoney(any()))
            .thenAnswer((_) async {});

        await tester.pumpWidget(makeTestable());

        await tester.enterText(find.byType(TextField), "150");
        await tester.tap(find.text("SEND"));
        await tester.pump();

        verify(() => mockWalletCubit.submitMoney(150.0)).called(1);
      });

  testWidgets("shows success bottom sheet on WalletSuccess",
          (tester) async {
        when(() => mockWalletCubit.stream)
            .thenAnswer((_) =>
            Stream.fromIterable([WalletSuccess()]));

        await tester.pumpWidget(makeTestable());

        // Trigger listener
        await tester.pumpAndSettle();

        expect(find.text("Send Money Success!"), findsOneWidget);
      });

  testWidgets("shows error bottom sheet on WalletError",
          (tester) async {
        when(() => mockWalletCubit.stream).thenAnswer(
              (_) => Stream.fromIterable([WalletError("err")]),
        );

        await tester.pumpWidget(makeTestable());
        await tester.pumpAndSettle();

        expect(find.text("Send Money Failed!"), findsOneWidget);
      });

  testWidgets("success sheet OK button closes sheet AND page",
          (tester) async {
        when(() => mockWalletCubit.stream)
            .thenAnswer((_) =>
            Stream.fromIterable([WalletSuccess()]));

        await tester.pumpWidget(makeTestable());
        await tester.pumpAndSettle();

        // Verify sheet is visible
        expect(find.text("Send Money Success!"), findsOneWidget);

        // Tap OK button
        await tester.tap(find.text("OK"));
        await tester.pumpAndSettle();

        // The SendMoneyPage should be popped → wallet page should appear
        expect(find.text("Send Money Success!"), findsNothing);
      });
}
