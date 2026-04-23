package com.ecommerce.platform.entity;

import jakarta.persistence.Embeddable;
import lombok.*;
import lombok.experimental.FieldDefaults;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@FieldDefaults(level = AccessLevel.PRIVATE)
@Embeddable
public class ShippingAddress {
    private String firstName;
    private String lastName;
    private String address;
    private String city;
    private String country;
    private String phone;
    private String email;
}