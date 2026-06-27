package com.idriss.minitransfert.repository;

import com.idriss.minitransfert.model.User;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.Optional;

/**
 * Ce repository permettant l'accès aux données
 * de la collection "users".
 *
 * Spring génère automatiquement
 * l'implémentation de cette interface.
 */
public interface UserRepository extends MongoRepository<User, String> {

    /**
     * Recherche un utilisateur par email.
     *
     * Exemple :
     * idriss@gmail.com
     */
    Optional<User> findByEmail(String email);
    
    /**
     * Recherche un utilisateur par téléphone.
     */
    Optional<User> findByPhone(String phone);

    /**
     * Vérifie si un email existe déjà.
     *
     * Utilisé lors de l'inscription.
     */
    boolean existsByEmail(String email);

    /**
     * Vérifie si un numéro existe déjà.
     */
    boolean existsByPhone(String phone);
}