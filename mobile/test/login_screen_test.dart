import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/providers/auth_provider.dart';
import 'package:mobile/providers/wallet_provider.dart';
import 'package:mobile/screens/auth/login_screen.dart';
import 'package:mobile/screens/home/home_screen.dart';
import 'package:mobile/widgets/custom_button.dart';
import 'package:mobile/widgets/custom_textfield.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:provider/provider.dart';

import 'login_screen_test.mocks.dart';

@GenerateMocks([AuthProvider, WalletProvider])
void main() {
  // Déclarez le mock pour qu'il soit accessible dans tous les tests.
  late MockAuthProvider mockAuthProvider;
  late MockWalletProvider mockWalletProvider;

  // setUp est appelé avant chaque test.
  setUp(() {
    mockAuthProvider = MockAuthProvider();
    mockWalletProvider = MockWalletProvider();
  });

  // Une fonction d'aide pour construire notre widget de test.
  // Elle enveloppe LoginScreen avec les providers nécessaires.
  Widget createLoginScreen() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>.value(value: mockAuthProvider),
        ChangeNotifierProvider<WalletProvider>.value(value: mockWalletProvider),
      ],
      child: const MaterialApp(
        home: LoginScreen(),
      ),
    );
  }

  testWidgets('LoginScreen UI should be displayed correctly', (WidgetTester tester) async {
    // Simulez l'état initial du provider.
    when(mockAuthProvider.isAuthenticated).thenReturn(false);
    when(mockAuthProvider.isLoading).thenReturn(false);

    // Construisez le widget.
    await tester.pumpWidget(createLoginScreen());

    // Vérifiez que les éléments de base sont présents.
    expect(find.text('Connexion'), findsOneWidget);
    expect(find.byType(CustomTextField), findsNWidgets(2)); // Email et mot de passe
    expect(find.byType(CustomButton), findsOneWidget);
    expect(find.text('Créer un compte'), findsOneWidget);
  });

  testWidgets('should show error when login fails', (WidgetTester tester) async {
    // 1. Préparation (Arrange)
    // Simulez l'état de chargement et le résultat de la méthode de connexion.
    when(mockAuthProvider.isAuthenticated).thenReturn(false);
    when(mockAuthProvider.isLoading).thenReturn(false);
    when(mockAuthProvider.login(email: 'idriss@test.com', password: 'password'))
        .thenAnswer((_) async {
      // Simulez le changement d'état après l'appel API.
      when(mockAuthProvider.isLoading).thenReturn(false);
      when(mockAuthProvider.errorMessage).thenReturn('Email ou mot de passe incorrect');
      return false; // La connexion a échoué.
    });

    // Construisez le widget.
    await tester.pumpWidget(createLoginScreen());

    // 2. Action (Act)
    // Entrez du texte dans les champs.
    await tester.enterText(find.widgetWithText(CustomTextField, 'Email'), 'idriss@test.com');
    await tester.enterText(find.widgetWithText(CustomTextField, 'Mot de passe'), 'password');

    // Appuyez sur le bouton de connexion.
    await tester.tap(find.byType(CustomButton));

    // Attendez que l'interface se mette à jour (par exemple, pour afficher le SnackBar).
    await tester.pumpAndSettle();

    // 3. Vérification (Assert)
    // Vérifiez que le message d'erreur est affiché dans un SnackBar.
    expect(find.text('Email ou mot de passe incorrect'), findsOneWidget);
  });

  testWidgets('should navigate to HomeScreen on successful login', (WidgetTester tester) async {
    // 1. Préparation (Arrange)
    // Simulez une connexion réussie.
    when(mockAuthProvider.isAuthenticated).thenReturn(false);
    when(mockAuthProvider.isLoading).thenReturn(false);
    when(mockAuthProvider.login(email: 'idriss@test.com', password: 'password123'))
        .thenAnswer((_) async {
      when(mockAuthProvider.isLoading).thenReturn(false);
      when(mockAuthProvider.isAuthenticated).thenReturn(true);
      return true; // La connexion a réussi.
    });

    // Simulez le comportement du WalletProvider que HomeScreen va utiliser.
    when(mockWalletProvider.isLoading).thenReturn(false);
    when(mockWalletProvider.balance).thenReturn(10000);
    when(mockWalletProvider.loadBalance()).thenAnswer((_) async {
      // Ne fait rien, mais évite une erreur de méthode non simulée.
    });

    // Construisez le widget.
    await tester.pumpWidget(createLoginScreen());

    // 2. Action (Act)
    await tester.enterText(find.widgetWithText(CustomTextField, 'Email'), 'idriss@test.com');
    await tester.enterText(find.widgetWithText(CustomTextField, 'Mot de passe'), 'password123');
    await tester.tap(find.byType(CustomButton));

    // Attendez la fin des transitions (navigation et SnackBar).
    await tester.pumpAndSettle();

    // 3. Vérification (Assert)
    // Vérifiez que l'écran d'accueil est maintenant affiché.
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}