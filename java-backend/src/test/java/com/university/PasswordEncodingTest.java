package com.university;

import org.junit.jupiter.api.Test;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.assertFalse;

class PasswordEncodingTest {
    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    @Test
    void encodedPasswordMatchesAndRejectsWrongPassword() {
        String hash = encoder.encode("demo-password");
        assertTrue(encoder.matches("demo-password", hash));
        assertFalse(encoder.matches("wrong-password", hash));
    }
}
