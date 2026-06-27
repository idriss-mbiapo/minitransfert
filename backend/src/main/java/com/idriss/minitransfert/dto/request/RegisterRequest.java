package com.idriss.minitransfert.dto.request;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

/**
 * Données reçues lors de l'inscription.
 */
@Data
public class RegisterRequest {

    /**
     * Nom complet.
     */
    @NotBlank(message = "Le nom est obligatoire")
    private String name;

    /**
     * Email utilisateur.
     */
    @NotBlank(message = "L'email est obligatoire")
    @Email(message = "Email invalide")
    private String email;

    /**
     * Téléphone.
     */
    @NotBlank(message = "Le numéro de téléphone est obligatoire")
    private String phone;

    /**
     * Mot de passe.
     */
    @NotBlank(message = "Le mot de passe est obligatoire")
    @Size(min = 6, message = "Le mot de passe doit contenir au moins 6 caractères")
    private String password;
}