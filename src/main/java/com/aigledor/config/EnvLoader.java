package com.aigledor.config;

import io.github.cdimascio.dotenv.Dotenv;

public class EnvLoader {
    private static Dotenv dotenv;
    
    static {
        try {
            dotenv = Dotenv.configure()
                .directory("./")
                .ignoreIfMissing()
                .load();
        } catch (Exception e) {
            System.err.println("Erreur chargement .env: " + e.getMessage());
        }
    }
    
    public static String get(String key) {
        if (dotenv != null) {
            String value = dotenv.get(key);
            if (value != null) return value;
        }
        return System.getenv(key);
    }
}