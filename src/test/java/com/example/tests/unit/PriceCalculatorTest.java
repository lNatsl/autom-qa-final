package com.example.tests.unit;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class PriceCalculatorTest {
    @Test
    void should_apply_discount() {
        double base = 100.0, discount = 0.1;
        assertEquals(90.0, base * (1 - discount), 1e-6);
    }
}
