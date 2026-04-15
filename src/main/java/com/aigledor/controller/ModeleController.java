package com.aigledor.controller;

import com.aigledor.dao.*;
import com.aigledor.model.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/modele/*")
public class ModeleController extends HttpServlet {
    private ModeleDAO modeleDAO;
    private GenreDAO genreDAO;
    private CatAgeDAO catAgeDAO;
    
    @Override
    public void init() {
        modeleDAO = new ModeleDAO();
        genreDAO = new GenreDAO();
        catAgeDAO = new CatAgeDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                listModeles(request, response);
            } else if (pathInfo.equals("/add")) {
                showAddForm(request, response);
            } else if (pathInfo.equals("/edit")) {
                showEditForm(request, response);
            } else if (pathInfo.equals("/delete")) {
                deleteModele(request, response);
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
                insertModele(request, response);
            } else if (pathInfo.equals("/update")) {
                updateModele(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
    private void listModeles(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<Modele> modeles = modeleDAO.getAllModeles();
        request.setAttribute("modeles", modeles);
        request.getRequestDispatcher("/views/modele/list.jsp").forward(request, response);
    }
    
    private void showAddForm(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<Genre> genres = genreDAO.getAllGenres();
        List<CatAge> catAges = catAgeDAO.getAllCatAges();
        
        request.setAttribute("genres", genres);
        request.setAttribute("catAges", catAges);
        request.getRequestDispatcher("/views/modele/add.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Modele modele = modeleDAO.getModele(id);
        List<Genre> genres = genreDAO.getAllGenres();
        List<CatAge> catAges = catAgeDAO.getAllCatAges();
        
        request.setAttribute("modele", modele);
        request.setAttribute("genres", genres);
        request.setAttribute("catAges", catAges);
        request.getRequestDispatcher("/views/modele/edit.jsp").forward(request, response);
    }
    
    private void insertModele(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        String nom = request.getParameter("nom");
        int idGenre = Integer.parseInt(request.getParameter("idGenre"));
        int idCatAge = Integer.parseInt(request.getParameter("idCatAge"));
        
        // Validation
        if (nom == null || nom.trim().isEmpty()) {
            request.setAttribute("error", "Le nom du modèle est requis");
            List<Genre> genres = genreDAO.getAllGenres();
            List<CatAge> catAges = catAgeDAO.getAllCatAges();
            request.setAttribute("genres", genres);
            request.setAttribute("catAges", catAges);
            request.getRequestDispatcher("/views/modele/add.jsp").forward(request, response);
            return;
        }
        
        // Vérifier si le modèle existe déjà
        if (modeleDAO.modeleExists(nom.trim(), idGenre, idCatAge)) {
            request.setAttribute("error", "Ce modèle existe déjà pour ce genre et cette catégorie d'âge");
            List<Genre> genres = genreDAO.getAllGenres();
            List<CatAge> catAges = catAgeDAO.getAllCatAges();
            request.setAttribute("genres", genres);
            request.setAttribute("catAges", catAges);
            request.getRequestDispatcher("/views/modele/add.jsp").forward(request, response);
            return;
        }
        
        Modele modele = new Modele();
        modele.setNom(nom.trim());
        modele.setIdGenre(idGenre);
        modele.setIdCatAge(idCatAge);
        
        modeleDAO.addModele(modele);
        response.sendRedirect(request.getContextPath() + "/modele/");
    }
    
    private void updateModele(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nom = request.getParameter("nom");
        int idGenre = Integer.parseInt(request.getParameter("idGenre"));
        int idCatAge = Integer.parseInt(request.getParameter("idCatAge"));
        
        // Validation
        if (nom == null || nom.trim().isEmpty()) {
            request.setAttribute("error", "Le nom du modèle est requis");
            Modele modele = modeleDAO.getModele(id);
            List<Genre> genres = genreDAO.getAllGenres();
            List<CatAge> catAges = catAgeDAO.getAllCatAges();
            request.setAttribute("modele", modele);
            request.setAttribute("genres", genres);
            request.setAttribute("catAges", catAges);
            request.getRequestDispatcher("/views/modele/edit.jsp").forward(request, response);
            return;
        }
        
        Modele modele = new Modele(id, nom.trim(), idGenre, idCatAge);
        modeleDAO.updateModele(modele);
        response.sendRedirect(request.getContextPath() + "/modele/");
    }
    
    private void deleteModele(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        int id = Integer.parseInt(request.getParameter("id"));
        try {
            modeleDAO.deleteModele(id);
            response.sendRedirect(request.getContextPath() + "/modele/");
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            listModeles(request, response);
        }
    }
}