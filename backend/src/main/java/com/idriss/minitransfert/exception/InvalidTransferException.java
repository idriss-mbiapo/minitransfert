package com.idriss.minitransfert.exception;

/**
 * Exception levée lorsqu'une règle
 * métier du transfert est violée.
 */
public class InvalidTransferException extends RuntimeException {

    public InvalidTransferException(String message) {
        super(message);
    }
}