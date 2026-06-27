import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/wallet_provider.dart';
import 'providers/transfer_provider.dart';
import 'screens/auth/login_screen.dart';

void main() {
  runApp(const MiniTransferApp());
}

class MiniTransferApp extends StatelessWidget {
  const MiniTransferApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(

      providers: [

        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => WalletProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => TransferProvider(),
        ),

      ],

      child: MaterialApp(

        debugShowCheckedModeBanner: false,

        title: 'MiniTransfer',

        theme: ThemeData(

          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
          ),

          useMaterial3: true,
        ),

        home: const LoginScreen(),
      ),
    );
  }
}