package com.idriss.minitransfert.controller;

import com.idriss.minitransfert.dto.request.TransferRequest;
import com.idriss.minitransfert.dto.response.ApiResponse;
import com.idriss.minitransfert.dto.response.HistoryResponse;
import com.idriss.minitransfert.dto.response.TransactionResponse;
import com.idriss.minitransfert.service.TransferService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus;
import java.util.List;

@RestController
@RequestMapping("/api/transfers")
@RequiredArgsConstructor
public class TransferController {

    private final TransferService transferService;

    /**
     * Effectuer un transfert.
     */
    @PostMapping
    public ResponseEntity<ApiResponse> transfer(

            @Valid
            @RequestBody
            TransferRequest request
    ) {
        ApiResponse response =
                transferService.transfer(request);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(response);
    }

    /**
     * Historique.
     */
    @GetMapping("/history")
    public ResponseEntity<HistoryResponse>
    history() {
        return ResponseEntity.ok(
                transferService.history()
        );
    }
}