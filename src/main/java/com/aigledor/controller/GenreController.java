package com.aigledor.controller;

import com.aigledor.dao.GenreDAO;
import com.aigledor.model.Genre;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/genre/*")
public class GenreController extends HttpServlet {
    private GenreDAO genreDAO;
    
    @Override
    public void init() {
        genreDAO = new GenreDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                listGenres(request, response);
            } else if (pathInfo.equals("/add")) {
                showAddForm(request, response);
            } else if (pathInfo.equals("/edit")) {
                showEditForm(request, response);
            } else if (pathInfo.equals("/delete")) {
                deleteGenre(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo.equals("/insert")) {
                insertGenre(request, response);
            } else if (pathInfo.equals("/update")) {
                updateGenre(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
    private void listGenres(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<Genre> genres = genreDAO.getAllGenres();
        request.setAttribute("genres", genres);
        request.getRequestDispatcher("/views/genre/list.jsp").forward(request, response);
    }
    
    private void showAddForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/genre/add.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Genre genre = genreDAO.getGenre(id);
        request.setAttribute("genre", genre);
        request.getRequestDispatcher("/views/genre/edit.jsp").forward(request, response);
    }
    
    private void insertGenre(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        String nom = request.getParameter("nom");
        Genre genre = new Genre();
        genre.setNom(nom);
        genreDAO.addGenre(genre);
        response.sendRedirect(request.getContextPath() + "/genre/");
    }
    
    private void updateGenre(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nom = request.getParameter("nom");
        Genre genre = new Genre(id, nom);
        genreDAO.updateGenre(genre);
        response.sendRedirect(request.getContextPath() + "/genre/");
    }
    
    private void deleteGenre(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        genreDAO.deleteGenre(id);
        response.sendRedirect(request.getContextPath() + "/genre/");
    }
}