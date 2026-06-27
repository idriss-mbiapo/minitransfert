package com.idriss.minitransfert.repository;

import com.idriss.minitransfert.model.Transaction;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List;

/**
 * Ce repository permettant de gérer
 * les transactions.
 */
public interface TransactionRepository extends MongoRepository<Transaction, String> {

    /**
     * Récupère toutes les transactions
     * où l'utilisateur est :
     *
     * - expéditeur
     * OU
     * - destinataire
     *
     * Le résultat est trié
     * par date décroissante.
     */
    List<Transaction> findBySenderIdOrReceiverIdOrderByCreatedAtDesc(
            String senderId,
            String receiverId
    );
}