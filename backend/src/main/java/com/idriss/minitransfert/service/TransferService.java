package com.idriss.minitransfert.service;

import com.idriss.minitransfert.dto.request.TransferRequest;
import com.idriss.minitransfert.dto.response.ApiResponse;
import com.idriss.minitransfert.dto.response.HistoryResponse;
import com.idriss.minitransfert.dto.response.TransactionResponse;
import com.idriss.minitransfert.exception.InsufficientBalanceException;
import com.idriss.minitransfert.exception.InvalidTransferException;
import com.idriss.minitransfert.exception.ResourceNotFoundException;
import com.idriss.minitransfert.model.Transaction;
import com.idriss.minitransfert.model.TransactionStatus;
import com.idriss.minitransfert.model.User;
import com.idriss.minitransfert.repository.TransactionRepository;
import com.idriss.minitransfert.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class TransferService {

    private final UserRepository userRepository;

    private final TransactionRepository transactionRepository;

    /**
     * Effectuer un transfert.
     */
    public ApiResponse transfer(
            TransferRequest request
    ) {

        /*
         * Email utilisateur connecté
         */
        String senderEmail =
                SecurityContextHolder
                        .getContext()
                        .getAuthentication()
                        .getName();

        /*
         * Expéditeur
         */
        User sender =
                userRepository
                        .findByEmail(senderEmail)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Utilisateur introuvable"
                                )
                        );

        /*
         * Destinataire
         */
        User receiver =
                userRepository
                        .findByEmail(
                                request.getReceiverEmail()
                        )
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Destinataire introuvable"
                                )
                        );

        /*
         * Vérification montant
         */
        if (request.getAmount() <= 0) {

            throw new InvalidTransferException(
                    "Le montant doit être supérieur à zéro"
            );
        }

        /*
         * Interdiction de s'envoyer de l'argent
         */
        if (sender.getId().equals(receiver.getId())) {

            throw new InvalidTransferException(
                    "Transfert vers soi-même interdit"
            );
        }

        /*
         * Vérification solde
         */
        if (sender.getBalance() < request.getAmount()) {

            throw new InsufficientBalanceException(
                    "Solde insuffisant"
            );
        }

        /*
         * Débit expéditeur
         */
        sender.setBalance(
                sender.getBalance()
                        - request.getAmount()
        );

        /*
         * Crédit destinataire
         */
        receiver.setBalance(
                receiver.getBalance()
                        + request.getAmount()
        );

        /*
         * Sauvegarde utilisateurs
         */
        userRepository.save(sender);
        userRepository.save(receiver);

        /*
         * Création transaction
         */
        Transaction transaction =
                Transaction.builder()
                        .senderId(sender.getId())
                        .receiverId(receiver.getId())
                        .amount(request.getAmount())
                        .status(TransactionStatus.SUCCESS)
                        .createdAt(LocalDateTime.now())
                        .build();

        transactionRepository.save(transaction);

        return ApiResponse.builder()
                .success(true)
                .message("Transfert effectué avec succès")
                .build();
    }

    /**
     * Historique utilisateur.
     */
    public HistoryResponse history() {

        String email =
                SecurityContextHolder
                        .getContext()
                        .getAuthentication()
                        .getName();

        User currentUser =
                userRepository
                        .findByEmail(email)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Utilisateur introuvable"
                                )
                        );

        List<Transaction> transactions =
                transactionRepository
                        .findBySenderIdOrReceiverIdOrderByCreatedAtDesc(
                                currentUser.getId(),
                                currentUser.getId()
                        );

        List<TransactionResponse> transactionResponses = transactions.stream()
                .map(transaction -> {

                    User sender =
                            userRepository.findById(
                                            transaction.getSenderId()
                                    )
                                    .orElse(null);

                    User receiver =
                            userRepository.findById(
                                            transaction.getReceiverId()
                                    )
                                    .orElse(null);

                    return TransactionResponse.builder()
                            .senderEmail(
                                    sender != null
                                            ? sender.getEmail()
                                            : "N/A"
                            )
                            .receiverEmail(
                                    receiver != null
                                            ? receiver.getEmail()
                                            : "N/A"
                            )
                            .amount(
                                    transaction.getAmount()
                            )
                            .status(
                                    transaction.getStatus()
                                            .name()
                            )
                            .createdAt(
                                    transaction.getCreatedAt()
                            )
                            .build();
                })
                .toList();

        return HistoryResponse.builder()
                .transactions(transactionResponses)
                .build();
    }
}