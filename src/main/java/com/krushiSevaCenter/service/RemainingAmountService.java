package com.krushiSevaCenter.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.RemainingAmoutDao;
import com.krushiSevaCenter.entity.RemainingAmount;

@Service
public class RemainingAmountService {

    @Autowired
    private RemainingAmoutDao remainingAmout;

    public List<RemainingAmount> findAll() {
        return remainingAmout.findAll();
    }

    public List<RemainingAmount> getByCustomerId(long customerId) {
        return remainingAmout.findByCustomerId((int) customerId);
    }

    public Optional<RemainingAmount> findByCustomerId(int id) {
        return remainingAmout.findByCustomerId2(id);
    }

    public void save(RemainingAmount existingRecord) {
        remainingAmout.save(existingRecord);
    }
}
