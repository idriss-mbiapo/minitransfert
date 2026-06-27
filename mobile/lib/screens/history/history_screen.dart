import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../models/transaction_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/transfer_provider.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
  });

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {

    super.initState();

    // Utiliser addPostFrameCallback pour s'assurer que le contexte est prêt
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // On rafraîchit l'historique à chaque fois que l'écran est affiché
      context.read<TransferProvider>().loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final transferProvider = context.watch<TransferProvider>();
    // On récupère l'email de l'utilisateur connecté depuis AuthProvider
    final currentUserEmail = context.watch<AuthProvider>().userEmail;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Historique des transactions"),
      ),

      // Utiliser RefreshIndicator pour permettre à l'utilisateur de rafraîchir la liste
      body: RefreshIndicator(
        onRefresh: () => context.read<TransferProvider>().loadHistory(),
        child: Builder(builder: (context) {
          if (transferProvider.isLoading && transferProvider.transactions.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (transferProvider.errorMessage != null &&
              transferProvider.transactions.isEmpty) {
            return Center(child: Text(transferProvider.errorMessage!));
          }
          if (transferProvider.transactions.isEmpty) {
            return const Center(
              child: Text("Aucune transaction dans votre historique."),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: transferProvider.transactions.length,
            itemBuilder: (context, index) {
              final transaction = transferProvider.transactions[index];
              // On détermine si la transaction est un envoi ou une réception
              final isSent = transaction.senderEmail == currentUserEmail;
              return _buildTransactionTile(transaction, isSent);
            },
          );
        }),
      ),
    );
  }

  // Widget pour afficher une seule transaction de manière claire
  Widget _buildTransactionTile(TransactionModel transaction, bool isSent) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      child: ListTile(
        leading: Icon(
          isSent ? Icons.arrow_upward : Icons.arrow_downward,
          color: isSent ? Colors.redAccent : Colors.green,
        ),
        title: Text(
          isSent
              ? "Envoyé à ${transaction.receiverEmail}"
              : "Reçu de ${transaction.senderEmail}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          // Formatage de la date pour une meilleure lisibilité
          DateFormat('le dd/MM/yyyy à HH:mm').format(transaction.createdAt),
        ),
        trailing: Text(
          "${isSent ? '-' : '+'} ${transaction.amount} FCFA",
          style: TextStyle(
            color: isSent ? Colors.redAccent : Colors.green,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}