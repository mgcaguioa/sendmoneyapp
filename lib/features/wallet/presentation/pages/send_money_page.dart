import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sndr/core/utils/app_extensions.dart';
import 'package:sndr/core/widgets/app_filled_button.dart';
import 'package:sndr/core/widgets/app_text_form_filled.dart';
import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/routes.dart';

import '../cubit/wallet_cubit.dart';

class SendMoneyPage extends StatefulWidget {
  const SendMoneyPage({super.key});

  @override
  State<SendMoneyPage> createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final amountCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Send Money",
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
      body: BlocListener<WalletCubit, WalletState>(
        listener: (context, state) {
          if (state is WalletSuccess) {
            _showResult(amountCtrl.text, true);
            amountCtrl.clear();

          } else if (state is WalletError) {
            _showResult(amountCtrl.text, false);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextFormField(
                controller: amountCtrl,
                hintText: 'Amount',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 24.0),
              AppFilledButton(
                label: 'SEND',
                color: Colors.blue,
                onTap: () {
                  final amount = double.tryParse(amountCtrl.text) ?? 0;
                  context.read<WalletCubit>().submitMoney(amount);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResult(String amount, bool isSuccess) {
    final message = isSuccess ? "You have successfully sent ₱${amount.toAmount()}!" : "Failed to send ₱${amount.toAmount()}";
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isSuccess ? Icons.check_circle : Icons.error,
                  color: isSuccess ? Colors.green : Colors.red,
                  size: 48.0,
                ),
                const SizedBox(height: 8.0),
                Text(
                  "Send Money ${isSuccess ? 'Success' : 'Failed'}!",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 18.0,
                  ),
                ),
                Text(
                  "$message\nPlease note that this is a mock txn and will not persist.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.blueGrey),
                ),
                const SizedBox(height: 8.0),
                AppFilledButton(
                  label: 'OK',
                  color: Colors.blueGrey,
                  padding: EdgeInsets.zero,
                  onTap: () {
                    Navigator.pop(context); // dismiss the bottom sheet
                    if (isSuccess) Navigator.pop(context); // dismiss page
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
