package com.idriss.minitransfert.config;

import com.idriss.minitransfert.security.JwtAuthenticationFilter;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;
import java.util.List;

/**
 * Configuration Spring Security pour la securite de l'application.
 */
@Configuration
@RequiredArgsConstructor
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtAuthenticationFilter;

    /**
     * BCrypt.
     */
    @Bean
    public PasswordEncoder passwordEncoder() {

        return new BCryptPasswordEncoder();
    }

    /**
     * Authentication Manager.
     */
    @Bean
    public AuthenticationManager authenticationManager(
            AuthenticationConfiguration configuration
    ) throws Exception {

        return configuration.getAuthenticationManager();
    }

    /**
     * Configuration CORS.
     */
    @Bean
    public CorsConfigurationSource corsConfigurationSource() {
        CorsConfiguration configuration = new CorsConfiguration();
        // Autoriser toutes les origines (à ajuster pour la production)
        configuration.setAllowedOrigins(List.of("*"));
        // Méthodes HTTP autorisées
        configuration.setAllowedMethods(List.of("GET", "POST", "PUT", "DELETE", "OPTIONS"));
        // En-têtes autorisés (important pour l'authentification)
        configuration.setAllowedHeaders(List.of("Authorization", "Content-Type"));
        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/api/**", configuration);
        return source;
    }

    /**
     * Configuration sécurité.
     */
    @Bean
    public SecurityFilterChain securityFilterChain(
            HttpSecurity http
    ) throws Exception {

        http

                /*on desactive le csrf car lors de l'utilisation d'API REST via jwt, ceci ne sera pas necesssaire
                 * 
                 */
                .csrf(csrf -> csrf.disable())
                
                // Activer la configuration CORS en utilisant le bean "corsConfigurationSource"
                .cors(cors -> cors.configurationSource(corsConfigurationSource()))

                /*JWT = Stateless: c'est a dire que le serveur ne garde pas l'etat de la session
                 * avec jwt l'authentification se fait avec un token et non une session serveur
                 */
                .sessionManagement(session ->
                        session.sessionCreationPolicy(
                                SessionCreationPolicy.STATELESS
                        )
                )

                /*
                 * Routes publiques
                 */
                .authorizeHttpRequests(auth -> auth

                        // Permettre les requêtes pre-flight OPTIONS pour le CORS
                        .requestMatchers(HttpMethod.OPTIONS, "/**")
                        .permitAll()

                        .requestMatchers(
                                "/api/auth/register",
                                "/api/auth/login"
                        )

                        .permitAll()

                        /*
                         * Tout le reste protégé
                         */
                        .anyRequest()
                        .authenticated()
                )

                /*
                 * Ajout filtre JWT avant le filtre d'authentification standard de spring security
                 * cela permet de lire le token, le validé puis authentifier l'utilisateur    
                 */
                .addFilterBefore(
                        jwtAuthenticationFilter,
                        UsernamePasswordAuthenticationFilter.class
                );

        return http.build();
    }
}