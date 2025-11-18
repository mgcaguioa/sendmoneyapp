import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sndr/core/usecases/usecase.dart';
import 'package:sndr/features/wallet/domain/repos/wallet_repo.dart';
import 'package:sndr/features/wallet/domain/usecases/get_balance.dart';
import 'package:dartz/dartz.dart';

class MockWalletRepo extends Mock implements WalletRepo {}

void main() {
  late MockWalletRepo mockRepo;
  late GetBalance usecase;

  setUp(() {
    mockRepo = MockWalletRepo();
    usecase = GetBalance(mockRepo);
  });

  test("should return balance from repository", () async {
    when(() => mockRepo.getBalance()).thenAnswer((_) async => 5000.0);

    final result = await usecase(NoParams());

    expect(result, equals(const Right(5000.0)));
    verify(() => mockRepo.getBalance()).called(1);
  });

  test("should return failure on exception", () async {
    when(() => mockRepo.getBalance()).thenThrow(Exception());

    final result = await usecase(NoParams());

    expect(result.isLeft(), true);
  });
}
