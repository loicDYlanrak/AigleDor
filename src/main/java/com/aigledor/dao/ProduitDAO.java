package com.aigledor.dao;

import com.aigledor.config.DatabaseConnection;
import com.aigledor.model.Produit;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProduitDAO {
    
    public void addProduit(Produit produit, BigDecimal prix) throws SQLException {
        Connection conn = null;
        PreparedStatement pstmtProduit = null;
        PreparedStatement pstmtTarif = null;
        ResultSet generatedKeys = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Insertion dans produits avec image
            String sqlProduit = "INSERT INTO produits (idModele, pointure, idCouleur, image) VALUES (?, ?, ?, ?)";
            pstmtProduit = conn.prepareStatement(sqlProduit, Statement.RETURN_GENERATED_KEYS);
            pstmtProduit.setInt(1, produit.getIdModele());
            pstmtProduit.setInt(2, produit.getPointure());
            pstmtProduit.setInt(3, produit.getIdCouleur());
            pstmtProduit.setString(4, produit.getImage());
            pstmtProduit.executeUpdate();
            
            // Récupérer l'ID généré
            generatedKeys = pstmtProduit.getGeneratedKeys();
            int produitId = 0;
            if (generatedKeys.next()) {
                produitId = generatedKeys.getInt(1);
            }
            
            // Insertion dans tarif
            String sqlTarif = "INSERT INTO tarif (idProduit, Prix) VALUES (?, ?)";
            pstmtTarif = conn.prepareStatement(sqlTarif);
            pstmtTarif.setInt(1, produitId);
            pstmtTarif.setBigDecimal(2, prix);
            pstmtTarif.executeUpdate();
            
            conn.commit();
        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            if (generatedKeys != null) generatedKeys.close();
            if (pstmtProduit != null) pstmtProduit.close();
            if (pstmtTarif != null) pstmtTarif.close();
            if (conn != null) conn.close();
        }
    }
    
    public Produit getProduit(int id) throws SQLException {
        String sql = "SELECT p.*, m.nom as modeleNom, c.nom as couleurNom, t.Prix " +
                     "FROM produits p " +
                     "JOIN modele m ON p.idModele = m.id " +
                     "JOIN couleur c ON p.idCouleur = c.id " +
                     "LEFT JOIN tarif t ON p.id = t.idProduit " +
                     "WHERE p.id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                Produit produit = new Produit();
                produit.setId(rs.getInt("id"));
                produit.setIdModele(rs.getInt("idModele"));
                produit.setModeleNom(rs.getString("modeleNom"));
                produit.setPointure(rs.getInt("pointure"));
                produit.setIdCouleur(rs.getInt("idCouleur"));
                produit.setCouleurNom(rs.getString("couleurNom"));
                produit.setPrix(rs.getBigDecimal("Prix"));
                produit.setImage(rs.getString("image")); // Récupérer l'image
                return produit;
            }
        }
        return null;
    }
    
    public List<Produit> getAllProduits() throws SQLException {
        List<Produit> produits = new ArrayList<>();
        String sql = "SELECT p.*, m.nom as modeleNom, c.nom as couleurNom, t.Prix " +
                     "FROM produits p " +
                     "JOIN modele m ON p.idModele = m.id " +
                     "JOIN couleur c ON p.idCouleur = c.id " +
                     "LEFT JOIN tarif t ON p.id = t.idProduit " +
                     "ORDER BY p.id DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Produit produit = new Produit();
                produit.setId(rs.getInt("id"));
                produit.setIdModele(rs.getInt("idModele"));
                produit.setModeleNom(rs.getString("modeleNom"));
                produit.setPointure(rs.getInt("pointure"));
                produit.setIdCouleur(rs.getInt("idCouleur"));
                produit.setCouleurNom(rs.getString("couleurNom"));
                produit.setPrix(rs.getBigDecimal("Prix"));
                produit.setImage(rs.getString("image")); // Récupérer l'image
                produits.add(produit);
            }
        }
        return produits;
    }
    
    public void updateProduit(Produit produit, BigDecimal prix) throws SQLException {
        Connection conn = null;
        PreparedStatement pstmtProduit = null;
        PreparedStatement pstmtTarif = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Mise à jour des produits avec image
            String sqlProduit = "UPDATE produits SET idModele = ?, pointure = ?, idCouleur = ?, image = ? WHERE id = ?";
            pstmtProduit = conn.prepareStatement(sqlProduit);
            pstmtProduit.setInt(1, produit.getIdModele());
            pstmtProduit.setInt(2, produit.getPointure());
            pstmtProduit.setInt(3, produit.getIdCouleur());
            pstmtProduit.setString(4, produit.getImage());
            pstmtProduit.setInt(5, produit.getId());
            pstmtProduit.executeUpdate();
            
            // Mise à jour du tarif
            String sqlTarif = "UPDATE tarif SET Prix = ? WHERE idProduit = ?";
            pstmtTarif = conn.prepareStatement(sqlTarif);
            pstmtTarif.setBigDecimal(1, prix);
            pstmtTarif.setInt(2, produit.getId());
            pstmtTarif.executeUpdate();
            
            conn.commit();
        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            if (pstmtProduit != null) pstmtProduit.close();
            if (pstmtTarif != null) pstmtTarif.close();
            if (conn != null) conn.close();
        }
    }
    
    public void deleteProduit(int id) throws SQLException {
        Connection conn = null;
        PreparedStatement pstmtTarif = null;
        PreparedStatement pstmtProduit = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            conn.setAutoCommit(false);
            
            // Supprimer d'abord le tarif
            String sqlTarif = "DELETE FROM tarif WHERE idProduit = ?";
            pstmtTarif = conn.prepareStatement(sqlTarif);
            pstmtTarif.setInt(1, id);
            pstmtTarif.executeUpdate();
            
            // Supprimer le produit
            String sqlProduit = "DELETE FROM produits WHERE id = ?";
            pstmtProduit = conn.prepareStatement(sqlProduit);
            pstmtProduit.setInt(1, id);
            pstmtProduit.executeUpdate();
            
            conn.commit();
        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback();
            }
            throw e;
        } finally {
            if (pstmtTarif != null) pstmtTarif.close();
            if (pstmtProduit != null) pstmtProduit.close();
            if (conn != null) conn.close();
        }
    }
    
    // Vérifier si un produit existe déjà (même modèle, pointure, couleur)
    public boolean produitExists(int idModele, int pointure, int idCouleur) throws SQLException {
        String sql = "SELECT COUNT(*) FROM produits WHERE idModele = ? AND pointure = ? AND idCouleur = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, idModele);
            pstmt.setInt(2, pointure);
            pstmt.setInt(3, idCouleur);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        }
        return false;
    }
}