package com.krushiSevaCenter.controller;

import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.fasterxml.jackson.core.JsonParser;
import com.fasterxml.jackson.databind.DeserializationContext;
import com.fasterxml.jackson.databind.JsonDeserializer;
import com.krushiSevaCenter.dao.ProductDao;
import com.krushiSevaCenter.entity.Product;

@Component
public class ProductDeserializer extends JsonDeserializer<Product> {

    @Autowired
    private ProductDao productDao;

    @Override
    public Product deserialize(JsonParser p, DeserializationContext ctxt) throws IOException {
        String productId = p.getText();
        return productDao.findById(Long.parseLong(productId)).orElse(null);
    }
}
