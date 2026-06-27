import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/validators.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_snackbar.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final _formKey =
      GlobalKey<FormState>();

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool _isPasswordObscured = true;

  Future<void> register() async {

    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    final provider =
        context.read<AuthProvider>();

    final success =
        await provider.register(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      password: passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      showCustomSnackBar(
        context,
        "Compte créé avec succès",
        type: SnackBarType.success,
      );

      // Rediriger vers la page de connexion après une inscription réussie
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
    } else {
      showCustomSnackBar(
        context,
        provider.errorMessage ?? "Erreur",
        type: SnackBarType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final provider =
        context.watch<AuthProvider>();

    return Scaffold(

      appBar: AppBar(
        title:
            const Text("Inscription"),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: ListView(
            children: [

              CustomTextField(
                controller:
                    nameController,
                label: "Nom",
                validator: Validators.notEmpty,
              ),

              const SizedBox(height: 15),

              CustomTextField(
                controller:
                    emailController,
                label: "Email",
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),

              const SizedBox(height: 15),

              CustomTextField(
                controller:
                    phoneController,
                label: "Téléphone",
                keyboardType: TextInputType.phone,
                validator: Validators.notEmpty,
              ),

              const SizedBox(height: 15),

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

              const SizedBox(height: 30),

              CustomButton(
                text: "S'inscrire",
                isLoading:
                    provider.isLoading,
                onPressed: register,
              ),
            ],
          ),
        ),
      ),
    );
  }
}