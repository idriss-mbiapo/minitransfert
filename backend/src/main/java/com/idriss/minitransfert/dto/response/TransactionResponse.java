package com.idriss.minitransfert.dto.response;

import com.idriss.minitransfert.model.TransactionStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

/**
 * Réponse d'une transaction.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TransactionResponse {

    private String senderEmail;

    private String receiverEmail;

    private Long amount;

    private String status;

    private LocalDateTime createdAt;
}