package com.idriss.minitransfert.service;

import com.idriss.minitransfert.dto.response.BalanceResponse;
import com.idriss.minitransfert.exception.ResourceNotFoundException;
import com.idriss.minitransfert.model.User;
import com.idriss.minitransfert.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.security.core.context.SecurityContextHolder;
/**
 * Gestion du portefeuille.
 */
@Service
@RequiredArgsConstructor
public class WalletService {

    private final UserRepository userRepository;

    /**
     * Retourne le solde.
     */
    public BalanceResponse getBalance() {

        String email =
                SecurityContextHolder
                        .getContext()
                        .getAuthentication()
                        .getName();

        User user =
                userRepository
                        .findByEmail(email)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Utilisateur introuvable"
                                )
                        );

        return BalanceResponse.builder()
                .balance(user.getBalance())
                .build();
    }
}