package com.krushiSevaCenter.controller;

import java.io.IOException;

import org.springframework.stereotype.Component;

import com.fasterxml.jackson.core.JsonGenerator;
import com.fasterxml.jackson.databind.JsonSerializer;
import com.fasterxml.jackson.databind.SerializerProvider;
import com.krushiSevaCenter.entity.customer;

@Component
public class CustomerSerializer extends JsonSerializer<customer> {

    @Override
    public void serialize(customer customer, JsonGenerator gen, SerializerProvider serializers) throws IOException {
        gen.writeStartObject();
        gen.writeNumberField("customer_ID", customer.getCustomer_ID());
        gen.writeStringField("customer_name", customer.getCustomer_name());
        gen.writeStringField("mobile_no", String.valueOf(customer.getMobile_no())); // Converting long to String
        gen.writeStringField("address", customer.getAddress());
        gen.writeStringField("aadhar_no", customer.getAadhar_no());
        // Add other fields if required
        gen.writeEndObject();
    }
}
