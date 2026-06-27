import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/providers/auth_provider.dart';
import 'package:mobile/screens/auth/login_screen.dart';
import 'package:mobile/screens/auth/register_screen.dart';
import 'package:mobile/widgets/custom_button.dart';
import 'package:mobile/widgets/custom_textfield.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:provider/provider.dart';

import 'register_screen_test.mocks.dart';

@GenerateMocks([AuthProvider])
void main() {
  late MockAuthProvider mockAuthProvider;

  setUp(() {
    mockAuthProvider = MockAuthProvider();
  });

  Widget createRegisterScreen() {
    return ChangeNotifierProvider<AuthProvider>.value(
      value: mockAuthProvider,
      child: const MaterialApp(
        home: RegisterScreen(),
      ),
    );
  }

  testWidgets('RegisterScreen UI should be displayed correctly', (WidgetTester tester) async {
    when(mockAuthProvider.isLoading).thenReturn(false);

    await tester.pumpWidget(createRegisterScreen());

    expect(find.text('Inscription'), findsOneWidget);
    expect(find.widgetWithText(CustomTextField, 'Nom'), findsOneWidget);
    expect(find.widgetWithText(CustomTextField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(CustomTextField, 'Téléphone'), findsOneWidget);
    expect(find.widgetWithText(CustomTextField, 'Mot de passe'), findsOneWidget);
    expect(find.byType(CustomButton), findsOneWidget);
  });

  testWidgets('should show success snackbar and navigate on successful registration', (WidgetTester tester) async {
    // 1. Préparation (Arrange)
    when(mockAuthProvider.isLoading).thenReturn(false);
    when(mockAuthProvider.register(
      name: 'idriss',
      email: 'idriss@test.com',
      phone: '123456789',
      password: 'password123',
    )).thenAnswer((_) async {
      when(mockAuthProvider.isLoading).thenReturn(false);
      return true; // L'inscription a réussi.
    });

    // Construire le widget.
    await tester.pumpWidget(createRegisterScreen());

    // 2. Action (Act)
    await tester.enterText(find.widgetWithText(CustomTextField, 'Nom'), 'idriss');
    await tester.enterText(find.widgetWithText(CustomTextField, 'Email'), 'idriss@test.com');
    await tester.enterText(find.widgetWithText(CustomTextField, 'Téléphone'), '123456789');
    await tester.enterText(find.widgetWithText(CustomTextField, 'Mot de passe'), 'password123');

    // On utilise `ensureVisible` si le bouton est hors de l'écran dans un ListView
    await tester.ensureVisible(find.byType(CustomButton));
    await tester.tap(find.byType(CustomButton));

    // Attendre la fin des animations et de la navigation.
    await tester.pumpAndSettle();

    // 3. Vérification (Assert)
    // Vérifier que le message de succès est affiché.
    expect(find.text('Compte créé avec succès'), findsOneWidget);

    // Vérifier que la navigation vers l'écran de connexion a eu lieu.
    // Le RegisterScreen n'est plus là, et le LoginScreen est présent.
    expect(find.byType(RegisterScreen), findsNothing);
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}