package com.example.customermanagement.repository;

import com.example.customermanagement.model.Customer;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/** Stores customers in memory. Data is cleared when the application stops. */
@Repository
public class CustomerRepository {

    private final Map<Long, Customer> customers = new HashMap<>();
    private long nextId = 1;

    public Customer save(Customer customer) {
        Customer savedCustomer = new Customer(
                nextId++, customer.name(), customer.email());
        customers.put(savedCustomer.id(), savedCustomer);
        return savedCustomer;
    }

    public List<Customer> findAll() {
        return new ArrayList<>(customers.values());
    }

    public Optional<Customer> findById(Long id) {
        return Optional.ofNullable(customers.get(id));
    }

    public Customer update(Long id, Customer customer) {
        Customer updatedCustomer = new Customer(id, customer.name(), customer.email());
        customers.put(id, updatedCustomer);
        return updatedCustomer;
    }

    public void deleteById(Long id) {
        customers.remove(id);
    }
}
