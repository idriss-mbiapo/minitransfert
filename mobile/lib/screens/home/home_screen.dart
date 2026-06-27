import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/wallet_provider.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/custom_snackbar.dart';
import '../auth/login_screen.dart';
import '../history/history_screen.dart';
import '../transfer/transfer_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  @override
  void initState() {

    super.initState();

    Future.microtask(() {
      context
          .read<WalletProvider>()
          .loadBalance();
    });
  }

  @override
  Widget build(BuildContext context) {

    final walletProvider =
        context.watch<WalletProvider>();

    return Scaffold(

      appBar: AppBar(

        title:
            const Text("MiniTransfer"),

        actions: [

          IconButton(
            icon:
                const Icon(Icons.logout),
            tooltip: "Déconnexion",
            onPressed: () async {

              await context
                  .read<AuthProvider>()
                  .logout();

              if (!mounted) return;

              showCustomSnackBar(
                context,
                "Vous avez été déconnecté.",
                type: SnackBarType.success,
              );

              if (!mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const LoginScreen(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: () => context.read<WalletProvider>().loadBalance(),
        child: walletProvider.isLoading && walletProvider.balance == 0
            ? const LoadingWidget()
            : Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      elevation: 4.0,
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            Text(
                              "Solde disponible",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 10),
                            if (walletProvider.isLoading)
                              const SizedBox(
                                  height: 30,
                                  width: 30,
                                  child: CircularProgressIndicator())
                            else
                              Text(
                                "${walletProvider.balance} FCFA",
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.send),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TransferScreen(),
                          ),
                        ).then((_) {
                          // Recharger le solde après un transfert potentiel
                          context.read<WalletProvider>().loadBalance();
                        });
                      },
                      label: const Text("Effectuer un transfert"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        textStyle: const TextStyle(fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 15),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.history),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HistoryScreen(),
                          ),
                        );
                      },
                      label: const Text("Voir l'historique"),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        textStyle: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<WalletProvider>().loadBalance(),
        tooltip: "Actualiser le solde",
        child: walletProvider.isLoading
          ? const SizedBox(
            height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white,))
          : const Icon(Icons.refresh),
      ),
    );
  }
}