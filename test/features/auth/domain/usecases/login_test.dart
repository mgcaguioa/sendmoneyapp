import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sndr/features/auth/domain/repos/auth_repo.dart';
import 'package:sndr/features/auth/domain/usecases/login.dart';
import 'package:dartz/dartz.dart';

class MockAuthRepo extends Mock implements AuthRepo {}

void main() {
  late Login usecase;
  late MockAuthRepo mockRepo;

  setUp(() {
    mockRepo = MockAuthRepo();
    usecase = Login(mockRepo);
  });

  test("should return true when login succeeds", () async {
    when(() => mockRepo.login("user", "1234"))
        .thenAnswer((_) async => true);

    final result = await usecase(LoginParams("user", "1234"));

    expect(result, equals(const Right(true)));
    verify(() => mockRepo.login("user", "1234")).called(1);
  });

  test("should return failure when login fails", () async {
    when(() => mockRepo.login("user", "wrong"))
        .thenAnswer((_) async => false);

    final result = await usecase(LoginParams("user", "wrong"));

    expect(result.isLeft(), true);
  });
}
