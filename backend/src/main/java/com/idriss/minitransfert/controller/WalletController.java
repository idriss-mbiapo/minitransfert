package com.idriss.minitransfert.controller;

import com.idriss.minitransfert.dto.response.BalanceResponse;
import com.idriss.minitransfert.service.WalletService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/wallet")
@RequiredArgsConstructor
public class WalletController {

    private final WalletService walletService;

    /**
     * Consultation du solde.
     */
    @GetMapping("/balance")
    public ResponseEntity<BalanceResponse> getBalance() {

        return ResponseEntity.ok(
                walletService.getBalance()
        );
    }
}