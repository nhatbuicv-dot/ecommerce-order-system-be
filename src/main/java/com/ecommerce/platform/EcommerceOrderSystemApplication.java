package com.ecommerce.platform;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableScheduling
public class EcommerceOrderSystemApplication {

	public static void main(String[] args) {
 		SpringApplication.run(EcommerceOrderSystemApplication.class, args);
	}

}
