import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/validators.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_snackbar.dart';
import '../home/home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final _formKey =
      GlobalKey<FormState>();

  final TextEditingController
      emailController =
      TextEditingController();

  final TextEditingController
      passwordController =
      TextEditingController();

  bool _isPasswordObscured = true;

  Future<void> login() async {

    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    final authProvider =
        context.read<AuthProvider>();

    final success =
        await authProvider.login(
      email:
          emailController.text.trim(),
      password:
          passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      showCustomSnackBar(
        context,
        "Connexion réussie !",
        type: SnackBarType.success,
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const HomeScreen(),
        ),
      );

    } else {

      showCustomSnackBar(
        context,
        authProvider.errorMessage ?? "Erreur de connexion",
        type: SnackBarType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final authProvider =
        context.watch<AuthProvider>();

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Connexion",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: Column(

            children: [

              const SizedBox(
                height: 40,
              ),

              CustomTextField(
                controller:
                    emailController,

                label: "Email",

                keyboardType:
                    TextInputType
                        .emailAddress,

                validator: Validators.email,
              ),

              const SizedBox(
                height: 20,
              ),

              CustomTextField(
                controller:
                    passwordController,

                label:
                    "Mot de passe",

                obscureText: _isPasswordObscured,

                validator: Validators.password,
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordObscured
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() => _isPasswordObscured = !_isPasswordObscured);
                  },
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              CustomButton(

                text: "Se connecter",

                isLoading:
                    authProvider
                        .isLoading,

                onPressed: login,
              ),

              const SizedBox(
                height: 20,
              ),

              TextButton(

                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const RegisterScreen(),
                    ),
                  );
                },

                child: const Text(
                  "Créer un compte",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}