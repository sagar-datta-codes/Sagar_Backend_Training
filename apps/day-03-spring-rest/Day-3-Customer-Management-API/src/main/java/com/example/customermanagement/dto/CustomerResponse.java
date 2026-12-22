package com.example.customermanagement.dto;

/** Data returned to a client. The server controls the customer ID. */
public record CustomerResponse(Long id, String name, String email) {
}
