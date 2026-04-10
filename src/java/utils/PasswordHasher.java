package utils;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class PasswordHasher {

    // Hash a password using SHA-256
    public static String hashPassword(String password) {
        if (password == null) {
            throw new IllegalArgumentException("Password cannot be null");
        }

        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashedBytes = md.digest(password.getBytes());

            StringBuilder sb = new StringBuilder();
            for (byte b : hashedBytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Error hashing password", e);
        }
    }

    // Hash only if password and confirmPassword match
    public static String hashIfMatch(String password, String confirmPassword) {
        if (password == null || confirmPassword == null) {
            return null;
        }
        if (password.equals(confirmPassword)) {
            return hashPassword(password);
        } else {
            return null; // Passwords do not match
        }
    }
}