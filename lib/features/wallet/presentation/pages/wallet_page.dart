import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sndr/core/utils/app_extensions.dart';
import 'package:sndr/core/widgets/app_filled_button.dart';
import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/routes.dart';

import '../cubit/wallet_cubit.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  bool _showBalance = true;
  double _balance = 0.0;

  @override
  void initState() {
    super.initState();
    context.read<WalletCubit>().loadWallet();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "MyWalletApp",
          style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.w900),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {
                context.read<AuthCubit>().logout();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.login,
                  (route) => false,
                );
              },
              icon: Icon(Icons.logout, color: Colors.red.shade700),
            ),
          ),
        ],
      ),
      body: BlocBuilder<WalletCubit, WalletState>(
        builder: (context, state) {
          // debugPrint('yow.state: ${state.toString()}');

          if (state is WalletLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is WalletError) {
            return Center(child: Text(state.message));
          }

          if (state is WalletLoaded) {
            _balance = state.balance;
          }

          if (state is WalletLoaded ||
              state is WalletTransactionsLoaded ||
              state is WalletSuccess) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _showBalance
                                ? "₱${_balance.toStringAsFixed(2).toAmount()}"
                                : "₱••••••",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              _showBalance
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () =>
                                setState(() => _showBalance = !_showBalance),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24.0),
                    AppFilledButton(
                      label: 'VIEW TRANSACTIONS',
                      color: Colors.blue,
                      onTap: () =>
                          Navigator.pushNamed(context, Routes.transactions),
                    ),
                    const SizedBox(height: 8.0),
                    AppFilledButton(
                      label: 'SEND MONEY',
                      color: Colors.blue,
                      onTap: () =>
                          Navigator.pushNamed(context, Routes.sendMoney),
                    ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
