package com.acme.ai_usage;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.ConfigurationPropertiesScan;

@SpringBootApplication
@ConfigurationPropertiesScan
public class AiUsageApplication {

	public static void main(String[] args) {
		SpringApplication.run(AiUsageApplication.class, args);
	}

}
