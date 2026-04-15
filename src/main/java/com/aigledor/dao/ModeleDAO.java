package com.aigledor.dao;

import com.aigledor.config.DatabaseConnection;
import com.aigledor.model.Modele;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ModeleDAO {
    
    public void addModele(Modele modele) throws SQLException {
        String sql = "INSERT INTO modele (nom, idGenre, idCatAge) VALUES (?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, modele.getNom());
            pstmt.setInt(2, modele.getIdGenre());
            pstmt.setInt(3, modele.getIdCatAge());
            pstmt.executeUpdate();
        }
    }
    
    public Modele getModele(int id) throws SQLException {
        String sql = "SELECT m.*, g.nom as genreNom, c.nom as catAgeNom " +
                     "FROM modele m " +
                     "JOIN genre g ON m.idGenre = g.id " +
                     "JOIN catAge c ON m.idCatAge = c.id " +
                     "WHERE m.id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                Modele modele = new Modele();
                modele.setId(rs.getInt("id"));
                modele.setNom(rs.getString("nom"));
                modele.setIdGenre(rs.getInt("idGenre"));
                modele.setGenreNom(rs.getString("genreNom"));
                modele.setIdCatAge(rs.getInt("idCatAge"));
                modele.setCatAgeNom(rs.getString("catAgeNom"));
                return modele;
            }
        }
        return null;
    }
    
    public List<Modele> getAllModeles() throws SQLException {
        List<Modele> modeles = new ArrayList<>();
        String sql = "SELECT m.*, g.nom as genreNom, c.nom as catAgeNom " +
                     "FROM modele m " +
                     "JOIN genre g ON m.idGenre = g.id " +
                     "JOIN catAge c ON m.idCatAge = c.id " +
                     "ORDER BY m.id";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Modele modele = new Modele();
                modele.setId(rs.getInt("id"));
                modele.setNom(rs.getString("nom"));
                modele.setIdGenre(rs.getInt("idGenre"));
                modele.setGenreNom(rs.getString("genreNom"));
                modele.setIdCatAge(rs.getInt("idCatAge"));
                modele.setCatAgeNom(rs.getString("catAgeNom"));
                modeles.add(modele);
            }
        }
        return modeles;
    }
    
    public void updateModele(Modele modele) throws SQLException {
        String sql = "UPDATE modele SET nom = ?, idGenre = ?, idCatAge = ? WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, modele.getNom());
            pstmt.setInt(2, modele.getIdGenre());
            pstmt.setInt(3, modele.getIdCatAge());
            pstmt.setInt(4, modele.getId());
            pstmt.executeUpdate();
        }
    }
    
    public void deleteModele(int id) throws SQLException {
        // Vérifier si le modèle est utilisé dans des produits
        String checkSql = "SELECT COUNT(*) FROM produits WHERE idModele = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
            checkStmt.setInt(1, id);
            ResultSet rs = checkStmt.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                throw new SQLException("Ce modèle est utilisé dans des produits et ne peut pas être supprimé");
            }
        }
        
        String sql = "DELETE FROM modele WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        }
    }
    
    public boolean modeleExists(String nom, int idGenre, int idCatAge) throws SQLException {
        String sql = "SELECT COUNT(*) FROM modele WHERE LOWER(nom) = LOWER(?) AND idGenre = ? AND idCatAge = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, nom);
            pstmt.setInt(2, idGenre);
            pstmt.setInt(3, idCatAge);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }
        return false;
    }
    
    public List<Modele> getModelesByGenre(int idGenre) throws SQLException {
        List<Modele> modeles = new ArrayList<>();
        String sql = "SELECT m.*, g.nom as genreNom, c.nom as catAgeNom " +
                     "FROM modele m " +
                     "JOIN genre g ON m.idGenre = g.id " +
                     "JOIN catAge c ON m.idCatAge = c.id " +
                     "WHERE m.idGenre = ? " +
                     "ORDER BY m.nom";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, idGenre);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Modele modele = new Modele();
                modele.setId(rs.getInt("id"));
                modele.setNom(rs.getString("nom"));
                modele.setIdGenre(rs.getInt("idGenre"));
                modele.setGenreNom(rs.getString("genreNom"));
                modele.setIdCatAge(rs.getInt("idCatAge"));
                modele.setCatAgeNom(rs.getString("catAgeNom"));
                modeles.add(modele);
            }
        }
        return modeles;
    }
}