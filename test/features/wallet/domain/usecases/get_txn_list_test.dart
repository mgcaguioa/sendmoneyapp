import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sndr/core/usecases/usecase.dart';
import 'package:sndr/features/wallet/domain/entities/txn.dart';
import 'package:sndr/features/wallet/domain/repos/wallet_repo.dart';
import 'package:sndr/features/wallet/domain/usecases/get_txn_list.dart';
import 'package:dartz/dartz.dart';

class MockWalletRepo extends Mock implements WalletRepo {}

void main() {
  late GetTxnList usecase;
  late MockWalletRepo mockRepo;

  setUp(() {
    mockRepo = MockWalletRepo();
    usecase = GetTxnList(mockRepo);
  });

  test("should return list of transactions", () async {
    final txns = [
      TxnEntity(
        id: 1,
        type: 'debit',
        amount: 100,
        referenceNo: 'REF1',
        createdAt: DateTime.now(),
      )
    ];

    when(() => mockRepo.getTransactions())
        .thenAnswer((_) async => txns);

    final result = await usecase(NoParams());

    expect(result, equals(Right(txns)));
    verify(() => mockRepo.getTransactions()).called(1);
  });

  test("should return failure on exception", () async {
    when(() => mockRepo.getTransactions())
        .thenThrow(Exception());

    final result = await usecase(NoParams());

    expect(result.isLeft(), true);
  });
}
