package com.example.customermanagement.service;

import com.example.customermanagement.dto.CustomerRequest;
import com.example.customermanagement.dto.CustomerResponse;
import com.example.customermanagement.repository.CustomerRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.web.server.ResponseStatusException;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class CustomerServiceTest {

    private CustomerService customerService;

    @BeforeEach
    void setUp() {
        // Manual constructor injection keeps this unit test simple.
        customerService = new CustomerService(new CustomerRepository());
    }

    @Test
    void createAndFindCustomer() {
        CustomerResponse created = customerService.createCustomer(
                new CustomerRequest("Himesh", "himesh@example.com"));

        assertEquals(1L, created.id());
        assertEquals("Himesh", customerService.getCustomerById(1L).name());
    }

    @Test
    void updateCustomer() {
        customerService.createCustomer(new CustomerRequest("Himesh", "old@example.com"));

        CustomerResponse updated = customerService.updateCustomer(
                1L, new CustomerRequest("Himesh Reddy", "new@example.com"));

        assertEquals("Himesh Reddy", updated.name());
        assertEquals("new@example.com", updated.email());
    }

    @Test
    void deleteCustomer() {
        customerService.createCustomer(new CustomerRequest("Himesh", "himesh@example.com"));
        customerService.deleteCustomer(1L);

        assertEquals(0, customerService.getAllCustomers().size());
    }

    @Test
    void missingCustomerReturnsNotFound() {
        ResponseStatusException exception = assertThrows(
                ResponseStatusException.class,
                () -> customerService.getCustomerById(999L));

        assertEquals(404, exception.getStatusCode().value());
    }
}
