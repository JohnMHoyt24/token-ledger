package com.acme.ai_usage;

import org.springframework.boot.SpringApplication;

/**
 * Runs the app against Testcontainers instead of compose.yaml:
 * {@code ./gradlew bootTestRun}.
 */
public class TestAiUsageApplication {

	public static void main(String[] args) {
		SpringApplication.from(AiUsageApplication::main)
			.with(TestcontainersConfiguration.class)
			.withAdditionalProfiles("test")
			.run(args);
	}

}
