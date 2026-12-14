package com.acme.ai_usage.config;

import java.time.Duration;
import java.util.List;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

/**
 * Typed application settings bound from {@code app.*}.
 */
@Validated
@ConfigurationProperties(prefix = "app")
public record AppProperties(@Valid @NotNull Providers providers, @Valid @NotNull Budgets budgets) {

	/**
	 * @param pollInterval how often provider usage/cost APIs are polled
	 */
	public record Providers(@NotNull Duration pollInterval) {
	}

	/**
	 * @param evaluationInterval how often budgets are evaluated against spend
	 * @param alertThresholds percentages of a budget that trigger an alert
	 */
	public record Budgets(@NotNull Duration evaluationInterval,
			@NotEmpty List<@Min(1) @Max(1000) Integer> alertThresholds) {
	}

}
