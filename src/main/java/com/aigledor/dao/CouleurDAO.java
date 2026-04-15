package com.aigledor.dao;

import com.aigledor.config.DatabaseConnection;
import com.aigledor.model.Couleur;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CouleurDAO {
    
    public void addCouleur(Couleur couleur) throws SQLException {
        String sql = "INSERT INTO couleur (nom) VALUES (?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, couleur.getNom());
            pstmt.executeUpdate();
        }
    }
    
    public Couleur getCouleur(int id) throws SQLException {
        String sql = "SELECT * FROM couleur WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return new Couleur(rs.getInt("id"), rs.getString("nom"));
            }
        }
        return null;
    }
    
    public List<Couleur> getAllCouleurs() throws SQLException {
        List<Couleur> couleurs = new ArrayList<>();
        String sql = "SELECT * FROM couleur ORDER BY id";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                couleurs.add(new Couleur(rs.getInt("id"), rs.getString("nom")));
            }
        }
        return couleurs;
    }
    
    public void updateCouleur(Couleur couleur) throws SQLException {
        String sql = "UPDATE couleur SET nom = ? WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, couleur.getNom());
            pstmt.setInt(2, couleur.getId());
            pstmt.executeUpdate();
        }
    }
    
    public void deleteCouleur(int id) throws SQLException {
        // Vérifier si la couleur est utilisée dans des produits
        String checkSql = "SELECT COUNT(*) FROM produits WHERE idCouleur = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
            checkStmt.setInt(1, id);
            ResultSet rs = checkStmt.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                throw new SQLException("Cette couleur est utilisée dans des produits et ne peut pas être supprimée");
            }
        }
        
        String sql = "DELETE FROM couleur WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        }
    }
    
    public boolean couleurExists(String nom) throws SQLException {
        String sql = "SELECT COUNT(*) FROM couleur WHERE LOWER(nom) = LOWER(?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, nom);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }
        return false;
    }
}