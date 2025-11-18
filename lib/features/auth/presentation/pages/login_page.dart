import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sndr/core/widgets/app_filled_button.dart';
import 'package:sndr/core/widgets/app_text_form_filled.dart';
import 'package:sndr/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sndr/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushReplacementNamed(context, Routes.wallet);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.wallet_outlined, size: 100.0, color: Colors.blue),
              Center(
                child: Text(
                  'MyWalletApp',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey.shade700,
                    height: 0.0,
                  ),
                ),
              ),
              const SizedBox(height: 32.0),
              AppTextFormField(controller: userCtrl, hintText: 'Username'),
              const SizedBox(height: 8.0),
              AppTextFormField(
                controller: passCtrl,
                hintText: 'Password',
                obscureText: true,
              ),
              const SizedBox(height: 24.0),
              AppFilledButton(
                label: 'LOGIN',
                color: Colors.blue,
                onTap: () => context.read<AuthCubit>().loginUser(
                  userCtrl.text,
                  passCtrl.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
