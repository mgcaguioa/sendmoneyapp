import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sndr/core/utils/app_extensions.dart';
import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/routes.dart';

import '../cubit/wallet_cubit.dart';

class TxnHistoryPage extends StatefulWidget {
  const TxnHistoryPage({super.key});

  @override
  State<TxnHistoryPage> createState() => _TxnHistoryPageState();
}

class _TxnHistoryPageState extends State<TxnHistoryPage> {
  @override
  void initState() {
    super.initState();
    context.read<WalletCubit>().loadTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Transaction History",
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
          if (state is WalletTransactionsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is WalletError) {
            return Center(child: Text(state.message));
          }

          if (state is WalletTransactionsLoaded) {
            if (state.transactions.isEmpty) {
              return const Center(child: Text("No transactions yet."));
            }

            final txns = state.transactions;
            return ListView.builder(
              itemCount: txns.length,
              itemBuilder: (_, i) {
                final tx = txns[i];
                final amt = tx.amount.toStringAsFixed(2).toAmount();
                return ListTile(
                  leading: Icon(
                    tx.type == "debit"
                        ? Icons.arrow_circle_up_outlined
                        : Icons.arrow_circle_down_outlined,
                    color: tx.type == "debit" ? Colors.red : Colors.green,
                  ),
                  title: Text(
                    "${tx.type == "debit" ? '-' : '+'} ₱$amt",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  subtitle: Text("Ref: ${tx.referenceNo}"),
                  trailing: Text(
                    "${tx.createdAt.toLocal()}".split(' ').first,
                    style: const TextStyle(fontSize: 12.0),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
