package com.HungAbc.DAO;

import com.HungAbc.Model.PaymentService;

import java.util.List;

public interface PaymentServiceDAO {
    public List<PaymentService> findAll();

    public PaymentService findById(int id);

    public void save(PaymentService paymentService);

    public void deleteById(int id);
}


