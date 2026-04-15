package com.aigledor.controller;

import com.aigledor.dao.CouleurDAO;
import com.aigledor.model.Couleur;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/couleur/*")
public class CouleurController extends HttpServlet {
    private CouleurDAO couleurDAO;
    
    @Override
    public void init() {
        couleurDAO = new CouleurDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                listCouleurs(request, response);
            } else if (pathInfo.equals("/add")) {
                showAddForm(request, response);
            } else if (pathInfo.equals("/edit")) {
                showEditForm(request, response);
            } else if (pathInfo.equals("/delete")) {
                deleteCouleur(request, response);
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
                insertCouleur(request, response);
            } else if (pathInfo.equals("/update")) {
                updateCouleur(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
    private void listCouleurs(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<Couleur> couleurs = couleurDAO.getAllCouleurs();
        request.setAttribute("couleurs", couleurs);
        request.getRequestDispatcher("/views/couleur/list.jsp").forward(request, response);
    }
    
    private void showAddForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/couleur/add.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Couleur couleur = couleurDAO.getCouleur(id);
        request.setAttribute("couleur", couleur);
        request.getRequestDispatcher("/views/couleur/edit.jsp").forward(request, response);
    }
    
    private void insertCouleur(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        String nom = request.getParameter("nom");
        
        // Validation
        if (nom == null || nom.trim().isEmpty()) {
            request.setAttribute("error", "Le nom de la couleur est requis");
            request.getRequestDispatcher("/views/couleur/add.jsp").forward(request, response);
            return;
        }
        
        // Vérifier si la couleur existe déjà
        if (couleurDAO.couleurExists(nom)) {
            request.setAttribute("error", "Cette couleur existe déjà");
            request.getRequestDispatcher("/views/couleur/add.jsp").forward(request, response);
            return;
        }
        
        Couleur couleur = new Couleur();
        couleur.setNom(nom.trim());
        couleurDAO.addCouleur(couleur);
        response.sendRedirect(request.getContextPath() + "/couleur/");
    }
    
    private void updateCouleur(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nom = request.getParameter("nom");
        
        // Validation
        if (nom == null || nom.trim().isEmpty()) {
            request.setAttribute("error", "Le nom de la couleur est requis");
            Couleur couleur = couleurDAO.getCouleur(id);
            request.setAttribute("couleur", couleur);
            request.getRequestDispatcher("/views/couleur/edit.jsp").forward(request, response);
            return;
        }
        
        Couleur couleur = new Couleur(id, nom.trim());
        couleurDAO.updateCouleur(couleur);
        response.sendRedirect(request.getContextPath() + "/couleur/");
    }
    
    private void deleteCouleur(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        int id = Integer.parseInt(request.getParameter("id"));
        try {
            couleurDAO.deleteCouleur(id);
            response.sendRedirect(request.getContextPath() + "/couleur/");
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            listCouleurs(request, response);
        }
    }
}