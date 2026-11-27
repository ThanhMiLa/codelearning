package com.thanhmila.codelearning.benchmark;

import com.thanhmila.codelearning.service.auth.RateLimitService;
import io.github.bucket4j.Bucket;
import io.github.bucket4j.BucketConfiguration;
import org.junit.jupiter.api.Test;
import org.springframework.test.util.ReflectionTestUtils;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

class RateLimitBenchmarkTest {

    @Test
    void enforcesTheExpectedIpQuota() {
        RateLimitService rateLimitService = new RateLimitService(null);
        rateLimitService.init();
        BucketConfiguration configuration = assertInstanceOf(BucketConfiguration.class,
                ReflectionTestUtils.getField(rateLimitService, "ipConfiguration"));
        long expectedCapacity = Long.getLong("benchmark.expected-ip-capacity", 100L);
        assertEquals(expectedCapacity, configuration.getBandwidths()[0].getCapacity());
        Bucket bucket = Bucket.builder().addLimit(configuration.getBandwidths()[0]).build();
        assertFalse(bucket.tryConsume(expectedCapacity + 1));
        assertTrue(bucket.tryConsume(expectedCapacity));
    }

    @Test
    void preservesTheAuthenticatedUserQuota() {
        RateLimitService rateLimitService = new RateLimitService(null);
        rateLimitService.init();
        BucketConfiguration configuration = assertInstanceOf(BucketConfiguration.class,
                ReflectionTestUtils.getField(rateLimitService, "userConfiguration"));
        assertEquals(10, configuration.getBandwidths()[0].getCapacity());
        Bucket bucket = Bucket.builder().addLimit(configuration.getBandwidths()[0]).build();
        assertFalse(bucket.tryConsume(11));
        assertTrue(bucket.tryConsume(10));
    }
}
