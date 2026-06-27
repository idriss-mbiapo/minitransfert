package com.idriss.minitransfert.security;

import com.idriss.minitransfert.security.JwtService;
import com.idriss.minitransfert.security.CustomUserDetailsService;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;
import java.io.IOException;

/**
 * ici c'est un filtre Spring Security qui s’exécute avant chaque requête
 * vérifie le token JWT
 * authentifie l’utilisateur si le token est valide.
 */

@Component
@RequiredArgsConstructor
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtService jwtService;

    private final CustomUserDetailsService userDetailsService;

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain
    ) throws ServletException, IOException {

        /*
         * Header Authorization
         */
        String authHeader =
                request.getHeader("Authorization");

        /*
         * Pas de token
         */
        if (authHeader == null ||
                !authHeader.startsWith("Bearer ")) {

            filterChain.doFilter(request, response);
            return;
        }

        /*
         * Suppression du préfixe Bearer
         */
        String token =
                authHeader.substring(7);

        /*
         * Vérification token
         */
        if (!jwtService.isTokenValid(token)) {

            filterChain.doFilter(request, response);
            return;
        }

        /*
         * Email contenu dans le token
         */
        String email =
                jwtService.extractUsername(token);

        /*
         * Utilisateur Spring Security
         */
        UserDetails userDetails =
                userDetailsService
                        .loadUserByUsername(email);

        /*
         * Création authentification
         */
        UsernamePasswordAuthenticationToken authentication =
                new UsernamePasswordAuthenticationToken(
                        userDetails,
                        null,
                        userDetails.getAuthorities()
                );

        authentication.setDetails(
                new WebAuthenticationDetailsSource()
                        .buildDetails(request)
        );

        /*
         * Utilisateur connecté
         */
        SecurityContextHolder
                .getContext()
                .setAuthentication(authentication);

        filterChain.doFilter(request, response);
       
    }
}