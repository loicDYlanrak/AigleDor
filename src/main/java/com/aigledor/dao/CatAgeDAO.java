package com.aigledor.dao;

import com.aigledor.config.DatabaseConnection;
import com.aigledor.model.CatAge;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CatAgeDAO {
    
    public void addCatAge(CatAge catAge) throws SQLException {
        String sql = "INSERT INTO catAge (nom, min, max) VALUES (?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, catAge.getNom());
            pstmt.setInt(2, catAge.getMin());
            pstmt.setInt(3, catAge.getMax());
            pstmt.executeUpdate();
        }
    }
    
    public CatAge getCatAge(int id) throws SQLException {
        String sql = "SELECT * FROM catAge WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                CatAge catAge = new CatAge();
                catAge.setId(rs.getInt("id"));
                catAge.setNom(rs.getString("nom"));
                catAge.setMin(rs.getInt("min"));
                catAge.setMax(rs.getInt("max"));
                return catAge;
            }
        }
        return null;
    }
    
    public List<CatAge> getAllCatAges() throws SQLException {
        List<CatAge> catAges = new ArrayList<>();
        String sql = "SELECT * FROM catAge ORDER BY min ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                CatAge catAge = new CatAge();
                catAge.setId(rs.getInt("id"));
                catAge.setNom(rs.getString("nom"));
                catAge.setMin(rs.getInt("min"));
                catAge.setMax(rs.getInt("max"));
                catAges.add(catAge);
            }
        }
        return catAges;
    }
    
    public void updateCatAge(CatAge catAge) throws SQLException {
        String sql = "UPDATE catAge SET nom = ?, min = ?, max = ? WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, catAge.getNom());
            pstmt.setInt(2, catAge.getMin());
            pstmt.setInt(3, catAge.getMax());
            pstmt.setInt(4, catAge.getId());
            pstmt.executeUpdate();
        }
    }
    
    public void deleteCatAge(int id) throws SQLException {
        // Vérifier si la catégorie d'âge est utilisée dans des modèles
        String checkSql = "SELECT COUNT(*) FROM modele WHERE idCatAge = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
            checkStmt.setInt(1, id);
            ResultSet rs = checkStmt.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                throw new SQLException("Cette catégorie d'âge est utilisée dans des modèles et ne peut pas être supprimée");
            }
        }
        
        String sql = "DELETE FROM catAge WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        }
    }
    
    public boolean catAgeExists(String nom) throws SQLException {
        String sql = "SELECT COUNT(*) FROM catAge WHERE LOWER(nom) = LOWER(?)";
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
    
    public boolean plageOverlap(int min, int max, Integer excludeId) throws SQLException {
        String sql;
        if (excludeId != null) {
            sql = "SELECT COUNT(*) FROM catAge WHERE ((min <= ? AND max >= ?) OR (min <= ? AND max >= ?) OR (min >= ? AND max <= ?)) AND id != ?";
        } else {
            sql = "SELECT COUNT(*) FROM catAge WHERE (min <= ? AND max >= ?) OR (min <= ? AND max >= ?) OR (min >= ? AND max <= ?)";
        }
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, max);
            pstmt.setInt(2, min);
            pstmt.setInt(3, min);
            pstmt.setInt(4, max);
            pstmt.setInt(5, min);
            pstmt.setInt(6, max);
            if (excludeId != null) {
                pstmt.setInt(7, excludeId);
            }
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }
        return false;
    }
    
    public CatAge getCatAgeByAge(int age) throws SQLException {
        String sql = "SELECT * FROM catAge WHERE min <= ? AND max >= ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, age);
            pstmt.setInt(2, age);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                CatAge catAge = new CatAge();
                catAge.setId(rs.getInt("id"));
                catAge.setNom(rs.getString("nom"));
                catAge.setMin(rs.getInt("min"));
                catAge.setMax(rs.getInt("max"));
                return catAge;
            }
        }
        return null;
    }
}