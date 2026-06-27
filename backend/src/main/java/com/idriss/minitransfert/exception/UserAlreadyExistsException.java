package com.idriss.minitransfert.exception;

/**
 * Exception levée lorsqu'un utilisateur
 * existe déjà.
 */
public class UserAlreadyExistsException extends RuntimeException {

    public UserAlreadyExistsException(String message) {
        super(message);
    }
}