class Validators {
  static String? notEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return "Ce champ ne peut pas être vide";
    }
    return null;
  }

  static String? email(
      String? value) {

    if (value == null ||
        value.isEmpty) {

      return "Email obligatoire";
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return "Format d'email invalide";
    }

    return null;
  }

  static String? password(
      String? value) {

    if (value == null ||
        value.length < 6) {

      return "Le mot de passe doit contenir au moins 6 caractères";
    }

    return null;
  }
}