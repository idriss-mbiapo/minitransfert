package com.idriss.minitransfert.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.LocalDateTime;

/**
 * Représente un utilisateur de l'application.
 *
 * Cette classe sera stockée dans la collection MongoDB "users".
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Document(collection = "users")
public class User {

    /**
     * Identifiant unique MongoDB.
     */
    @Id
    private String id;

    /**
     * Nom complet de l'utilisateur.
     */
    private String name;

    /**
     * Email unique.
     */
    private String email;

    /**
     * Numéro de téléphone unique.
     */
    private String phone;

    /**
     * Mot de passe chiffré avec BCrypt.
     *
     * ATTENTION :
     * Ne jamais stocker un mot de passe en clair.
     */
    private String password;

    /**
     * Solde du portefeuille.
     *
     * On utilise Long pour représenter les FCFA.
     *
     * Exemple :
     * 10000 = 10 000 FCFA
     *
     * On évite float et double pour l'argent.
     */
    private Long balance;

    /**
     * Date de création du compte.
     */
    private LocalDateTime createdAt;
}