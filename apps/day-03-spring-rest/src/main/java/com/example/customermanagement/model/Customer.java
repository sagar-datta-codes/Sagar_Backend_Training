package com.example.customermanagement.model;

/** Internal customer model used by the service and repository layers. */
public record Customer(Long id, String name, String email) {
}
