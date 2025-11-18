abstract class AuthLocalDataSource {
  Future<bool> login(String username, String password);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  @override
  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 500)); // simulate DB

    return username == "user" && password == "1234";
  }
}
