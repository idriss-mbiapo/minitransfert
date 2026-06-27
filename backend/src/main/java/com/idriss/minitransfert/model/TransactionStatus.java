package com.idriss.minitransfert.model;

/**
 * Représente létat dune transaction.
 *
 * Utiliser un Enum évite les erreurs de saisie
 * comme "success", "SUCCESS", "Succes", etc.
*/
public enum TransactionStatus {

    // Transaction effectuée avec succès
    SUCCESS,

    // Transaction échouée
    FAILED
}