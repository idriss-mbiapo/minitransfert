package com.idriss.minitransfert.service;

import com.idriss.minitransfert.dto.request.LoginRequest;
import com.idriss.minitransfert.dto.request.RegisterRequest;
import com.idriss.minitransfert.dto.response.ApiResponse;
import com.idriss.minitransfert.dto.response.AuthResponse;
import com.idriss.minitransfert.exception.ResourceNotFoundException;
import com.idriss.minitransfert.exception.UserAlreadyExistsException;
import com.idriss.minitransfert.model.User;
import com.idriss.minitransfert.security.JwtService;
import com.idriss.minitransfert.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;

/**
 * Service responsable
 * de l'authentification.
 */
@Service
@RequiredArgsConstructor
public class AuthService {

    /**
     * Injection automatique
     * du repository utilisateur.
     */
    private final UserRepository userRepository;

    /**
     * encodeur de mot de passe
     * pour sécuriser les mots de passe.
     */
    private final PasswordEncoder passwordEncoder;

    /**
     * Service pour la gestion des JWT.
     */
    private final JwtService jwtService;

    /**
     * Inscription utilisateur.
     */
    public ApiResponse register(RegisterRequest request) {

        /*
         * Vérification email unique
         */
        if (userRepository.existsByEmail(request.getEmail())) {

            throw new UserAlreadyExistsException(
                    "Cet email est déjà utilisé"
            );
        }

        /*
         * Vérification téléphone unique
         */
        if (userRepository.existsByPhone(request.getPhone())) {

            throw new UserAlreadyExistsException(
                    "Ce numéro de téléphone est déjà utilisé"
            );
        }

        /*
         * Création utilisateur
         */
        User user = User.builder()
                .name(request.getName())
                .email(request.getEmail())
                .phone(request.getPhone())

                /*
                 * Encodage mot de passe
                 */
                .password(
                        passwordEncoder.encode(
                                request.getPassword()
                        )
                )

                /*
                 * Solde initial demandé
                 * dans l'énoncé
                 */
                .balance(10000L)

                .createdAt(LocalDateTime.now())
                .build();

        userRepository.save(user);

        return ApiResponse.builder()
                .success(true)
                .message("Utilisateur créé avec succès")
                .build();
    }

    /**
     * Connexion utilisateur.
     */
    public AuthResponse login(LoginRequest request) {

        User user = userRepository
                .findByEmail(request.getEmail())
                .orElseThrow(() ->
                        new ResourceNotFoundException(
                                "Email ou mot de passe incorrect"
                        )
                );

        boolean passwordMatches =
                passwordEncoder.matches(
                        request.getPassword(),
                        user.getPassword()
                );

        if (!passwordMatches) {

            throw new ResourceNotFoundException(
                    "Email ou mot de passe incorrect"
            );
        }

        String token =
        jwtService.generateToken(
                user.getEmail()
        );

        return AuthResponse.builder()
                .token(token)
                .message("Connexion réussie")
                .build();
    }
}