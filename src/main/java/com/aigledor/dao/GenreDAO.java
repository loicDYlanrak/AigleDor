package com.aigledor.dao;

import com.aigledor.config.DatabaseConnection;
import com.aigledor.model.Genre;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GenreDAO {
    
    public void addGenre(Genre genre) throws SQLException {
        String sql = "INSERT INTO genre (nom) VALUES (?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, genre.getNom());
            pstmt.executeUpdate();
        }
    }
    
    public Genre getGenre(int id) throws SQLException {
        String sql = "SELECT * FROM genre WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return new Genre(rs.getInt("id"), rs.getString("nom"));
            }
        }
        return null;
    }
    
    public List<Genre> getAllGenres() throws SQLException {
        List<Genre> genres = new ArrayList<>();
        String sql = "SELECT * FROM genre ORDER BY id";
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                genres.add(new Genre(rs.getInt("id"), rs.getString("nom")));
            }
        }
        return genres;
    }
    
    public void updateGenre(Genre genre) throws SQLException {
        String sql = "UPDATE genre SET nom = ? WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, genre.getNom());
            pstmt.setInt(2, genre.getId());
            pstmt.executeUpdate();
        }
    }
    
    public void deleteGenre(int id) throws SQLException {
        String sql = "DELETE FROM genre WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        }
    }
}