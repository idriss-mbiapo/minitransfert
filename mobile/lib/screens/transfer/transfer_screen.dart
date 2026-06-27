import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/transfer_provider.dart';
import '../../utils/validators.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_snackbar.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _amountController = TextEditingController();

  Future<void> _performTransfer() async {
    // 1. Validation du formulaire : si les champs sont vides, les erreurs s'affichent.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final provider = context.read<TransferProvider>();
    final amount = int.tryParse(_amountController.text);

    if (amount == null) {
      showCustomSnackBar(
        context,
        "Le montant saisi est invalide.",
        type: SnackBarType.error,
      );
      return;
    }

    // Le nom de la méthode dans votre provider est `transfer`
    final success = await provider.transfer(
      receiverEmail: _emailController.text.trim(),
      amount: amount,
    );

    if (!mounted) return;

    if (success) {
      // 2. Affichage du SnackBar de succès
      showCustomSnackBar(
        context,
        "Transfert effectué avec succès !",
        type: SnackBarType.success,
      );
      _formKey.currentState?.reset();
      _emailController.clear();
      _amountController.clear();
    } else {
      showCustomSnackBar(
        context,
        provider.errorMessage ?? "Erreur lors du transfert.",
        type: SnackBarType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransferProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Effectuer un transfert"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // 3. Utilisation des widgets personnalisés pour la cohérence
              CustomTextField(
                controller: _emailController,
                label: "Email du destinataire",
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _amountController,
                label: "Montant",
                keyboardType: TextInputType.number,
                validator: Validators.notEmpty,
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: "Envoyer",
                isLoading: provider.isLoading,
                onPressed: _performTransfer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
