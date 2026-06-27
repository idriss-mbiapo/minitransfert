package com.idriss.minitransfert.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Positive;
import lombok.Data;

/**
 * Requête de transfert d'argent.
 */
@Data
public class TransferRequest {

    /**
     * Destinataire.
     *
     * ici on utilise l'email du destinataire pour l'identifier
     */
    @NotBlank(message = "Email destinataire obligatoire")
    private String receiverEmail;

    /**
     * Montant à transférer.
     */
    @Positive(message = "Le montant doit être supérieur à zéro")
    private Long amount;
   
}