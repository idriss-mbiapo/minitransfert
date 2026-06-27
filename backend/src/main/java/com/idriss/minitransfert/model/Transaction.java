package com.idriss.minitransfert.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;
import com.idriss.minitransfert.model.TransactionStatus;
import java.time.LocalDateTime;

/**
 * Représente un transfert d'argent.
 *
 * Chaque transfert est enregistré
 * dans la collection MongoDB "transactions".
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Document(collection = "transactions")
public class Transaction {

    /**
     * Identifiant unique MongoDB.
     */
    @Id
    private String id;

    /**
     * Identifiant de l'expéditeur.
     */
    private String senderId;

    /**
     * Identifiant du destinataire.
     */
    private String receiverId;

    /**
     * Montant transféré.
     *
     * Ex:
     * 5000 = 5 000 FCFA
     */
    private Long amount;

    /**
     * Statut de la transaction.
     *
     * SUCCESS
     * FAILED
     */
    private TransactionStatus status;

    /**
     * Date et heure du transfert.
     */
    private LocalDateTime createdAt;
}