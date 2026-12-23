package com.example.customermanagement.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

/** Validated data accepted from a client when creating or replacing a customer. */
public record CustomerRequest(
        @NotBlank(message = "Name must not be blank") String name,
        @NotBlank(message = "Email must not be blank")
        @Email(message = "Email must be valid") String email) {
}
