import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sndr/features/wallet/domain/repos/wallet_repo.dart';
import 'package:sndr/features/wallet/domain/usecases/send_money.dart';
import 'package:dartz/dartz.dart';

class MockWalletRepo extends Mock implements WalletRepo {}

void main() {
  late SendMoney usecase;
  late MockWalletRepo mockRepo;

  setUp(() {
    mockRepo = MockWalletRepo();
    usecase = SendMoney(mockRepo);
  });

  test("should return true when sending succeeds", () async {
    when(() => mockRepo.sendMoney(100))
        .thenAnswer((_) async => true);

    final result = await usecase(SendMoneyParams(100));

    expect(result, equals(const Right(true)));
    verify(() => mockRepo.sendMoney(100)).called(1);
  });

  test("should return failure when sending fails", () async {
    when(() => mockRepo.sendMoney(100))
        .thenAnswer((_) async => false);

    final result = await usecase(SendMoneyParams(100));

    expect(result.isLeft(), true);
  });
}
