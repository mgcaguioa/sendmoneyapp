import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:sndr/features/wallet/domain/usecases/get_txn_list.dart';

import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/repos/auth_repo_impl.dart';
import 'features/auth/domain/repos/auth_repo.dart';
import 'features/auth/domain/usecases/login.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/wallet/data/datasources/wallet_remote_datasource.dart';
import 'features/wallet/data/repos/wallet_repo_impl.dart';
import 'features/wallet/domain/repos/wallet_repo.dart';
import 'features/wallet/domain/usecases/get_balance.dart';
import 'features/wallet/domain/usecases/send_money.dart';
import 'features/wallet/presentation/cubit/wallet_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // HTTP Client
  sl.registerLazySingleton(() => http.Client());

  // -----------------------
  // AUTH
  // -----------------------
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<AuthRepo>(() => AuthRepoImpl(sl()));
  sl.registerLazySingleton(() => Login(sl()));

  sl.registerFactory(() => AuthCubit(login: sl()));

  // -----------------------
  // WALLET
  // -----------------------
  // Remote data source
  sl.registerLazySingleton<WalletRemoteDataSource>(
        () => WalletRemoteDataSourceImpl(sl()),
  );

  // Wallet repo using remote
  sl.registerLazySingleton<WalletRepo>(() => WalletRepoImpl(sl()));

  // sl.registerLazySingleton<WalletLocalDataSource>(
  //   () => WalletLocalDataSourceImpl(),
  // );
  // sl.registerLazySingleton<WalletRepo>(() => WalletRepoImpl(sl()));

  sl.registerLazySingleton(() => GetBalance(sl()));
  sl.registerLazySingleton(() => SendMoney(sl()));
  sl.registerLazySingleton(() => GetTxnList(sl()));

  sl.registerFactory(
    () => WalletCubit(getBalance: sl(), sendMoney: sl(), getTransactions: sl()),
  );

  print("AuthCubit instance test: ${sl<AuthCubit>()}");
}

List<BlocProvider> get blocProviders => [
  BlocProvider(create: (_) => sl<AuthCubit>()),
  BlocProvider(create: (_) => sl<WalletCubit>()),
];
