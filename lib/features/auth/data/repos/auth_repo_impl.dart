import 'package:sndr/features/auth/domain/repos/auth_repo.dart';

import '../datasources/auth_local_datasource.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthLocalDataSource dataSource;

  AuthRepoImpl(this.dataSource);

  @override
  Future<bool> login(String username, String password) async {
    return await dataSource.login(username, password);
  }
}
