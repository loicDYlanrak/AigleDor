package com.aigledor.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {
    private static Connection connection = null;
    
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Erreur chargement driver MySQL: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    public static Connection getConnection() throws SQLException {
        try {
            if (connection == null || connection.isClosed()) {
                String url = EnvLoader.get("DB_URL");
                String user = EnvLoader.get("DB_USER");
                String password = EnvLoader.get("DB_PASSWORD");
                
                if (url == null || user == null || password == null) {
                    throw new SQLException("Variables d'environnement non chargées correctement");
                }
                
                connection = DriverManager.getConnection(url, user, password);
                System.out.println("Connexion MySQL établie avec succès");
            }
        } catch (SQLException e) {
            System.err.println("Erreur de connexion à la base: " + e.getMessage());
            throw e;
        }
        return connection;
    }
    
    public static void closeConnection() {
        if (connection != null) {
            try {
                connection.close();
                System.out.println("Connexion MySQL fermée");
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}