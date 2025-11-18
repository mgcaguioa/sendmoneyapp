import 'package:flutter/material.dart';

import 'package:sndr/features/auth/presentation/pages/login_page.dart';
import 'package:sndr/features/wallet/presentation/pages/send_money_page.dart';
import 'package:sndr/features/wallet/presentation/pages/txn_history_page.dart';
import 'package:sndr/features/wallet/presentation/pages/wallet_page.dart';

class Routes {
  static const login = '/login';
  static const wallet = '/wallet';
  static const sendMoney = '/send-money';
  static const transactions = '/transactions';

  static Map<String, WidgetBuilder> routes = {
    login: (_) => const LoginPage(),
    wallet: (_) => const WalletPage(),
    sendMoney: (_) => const SendMoneyPage(),
    transactions: (_) => const TxnHistoryPage(),
  };
}
