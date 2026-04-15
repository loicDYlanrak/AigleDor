package com.aigledor.controller;

import com.aigledor.dao.CatAgeDAO;
import com.aigledor.model.CatAge;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/catage/*")
public class CatAgeController extends HttpServlet {
    private CatAgeDAO catAgeDAO;
    
    @Override
    public void init() {
        catAgeDAO = new CatAgeDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                listCatAges(request, response);
            } else if (pathInfo.equals("/add")) {
                showAddForm(request, response);
            } else if (pathInfo.equals("/edit")) {
                showEditForm(request, response);
            } else if (pathInfo.equals("/delete")) {
                deleteCatAge(request, response);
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
                insertCatAge(request, response);
            } else if (pathInfo.equals("/update")) {
                updateCatAge(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
    
    private void listCatAges(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        List<CatAge> catAges = catAgeDAO.getAllCatAges();
        request.setAttribute("catAges", catAges);
        request.getRequestDispatcher("/views/catage/list.jsp").forward(request, response);
    }
    
    private void showAddForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/catage/add.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        CatAge catAge = catAgeDAO.getCatAge(id);
        request.setAttribute("catAge", catAge);
        request.getRequestDispatcher("/views/catage/edit.jsp").forward(request, response);
    }
    
    private void insertCatAge(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        String nom = request.getParameter("nom");
        String minStr = request.getParameter("min");
        String maxStr = request.getParameter("max");
        
        // Validation
        if (nom == null || nom.trim().isEmpty()) {
            request.setAttribute("error", "Le nom de la catégorie d'âge est requis");
            request.getRequestDispatcher("/views/catage/add.jsp").forward(request, response);
            return;
        }
        
        int min, max;
        try {
            min = Integer.parseInt(minStr);
            max = Integer.parseInt(maxStr);
            
            if (min < 0) {
                request.setAttribute("error", "L'âge minimum ne peut pas être négatif");
                request.getRequestDispatcher("/views/catage/add.jsp").forward(request, response);
                return;
            }
            
            if (max < min) {
                request.setAttribute("error", "L'âge maximum doit être supérieur ou égal à l'âge minimum");
                request.getRequestDispatcher("/views/catage/add.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Les âges minimum et maximum doivent être des nombres valides");
            request.getRequestDispatcher("/views/catage/add.jsp").forward(request, response);
            return;
        }
        
        // Vérifier si le nom existe déjà
        if (catAgeDAO.catAgeExists(nom.trim())) {
            request.setAttribute("error", "Cette catégorie d'âge existe déjà");
            request.getRequestDispatcher("/views/catage/add.jsp").forward(request, response);
            return;
        }
        
        // Vérifier le chevauchement des plages
        if (catAgeDAO.plageOverlap(min, max, null)) {
            request.setAttribute("error", "Cette plage d'âge chevauche une catégorie existante");
            request.getRequestDispatcher("/views/catage/add.jsp").forward(request, response);
            return;
        }
        
        CatAge catAge = new CatAge();
        catAge.setNom(nom.trim());
        catAge.setMin(min);
        catAge.setMax(max);
        
        catAgeDAO.addCatAge(catAge);
        response.sendRedirect(request.getContextPath() + "/catage/");
    }
    
    private void updateCatAge(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        int id = Integer.parseInt(request.getParameter("id"));
        String nom = request.getParameter("nom");
        String minStr = request.getParameter("min");
        String maxStr = request.getParameter("max");
        
        // Validation
        if (nom == null || nom.trim().isEmpty()) {
            request.setAttribute("error", "Le nom de la catégorie d'âge est requis");
            CatAge catAge = catAgeDAO.getCatAge(id);
            request.setAttribute("catAge", catAge);
            request.getRequestDispatcher("/views/catage/edit.jsp").forward(request, response);
            return;
        }
        
        int min, max;
        try {
            min = Integer.parseInt(minStr);
            max = Integer.parseInt(maxStr);
            
            if (min < 0) {
                request.setAttribute("error", "L'âge minimum ne peut pas être négatif");
                CatAge catAge = catAgeDAO.getCatAge(id);
                request.setAttribute("catAge", catAge);
                request.getRequestDispatcher("/views/catage/edit.jsp").forward(request, response);
                return;
            }
            
            if (max < min) {
                request.setAttribute("error", "L'âge maximum doit être supérieur ou égal à l'âge minimum");
                CatAge catAge = catAgeDAO.getCatAge(id);
                request.setAttribute("catAge", catAge);
                request.getRequestDispatcher("/views/catage/edit.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Les âges minimum et maximum doivent être des nombres valides");
            CatAge catAge = catAgeDAO.getCatAge(id);
            request.setAttribute("catAge", catAge);
            request.getRequestDispatcher("/views/catage/edit.jsp").forward(request, response);
            return;
        }
        
        // Vérifier le chevauchement des plages (excluant la catégorie actuelle)
        if (catAgeDAO.plageOverlap(min, max, id)) {
            request.setAttribute("error", "Cette plage d'âge chevauche une autre catégorie existante");
            CatAge catAge = catAgeDAO.getCatAge(id);
            request.setAttribute("catAge", catAge);
            request.getRequestDispatcher("/views/catage/edit.jsp").forward(request, response);
            return;
        }
        
        CatAge catAge = new CatAge(id, nom.trim(), min, max);
        catAgeDAO.updateCatAge(catAge);
        response.sendRedirect(request.getContextPath() + "/catage/");
    }
    
    private void deleteCatAge(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException, ServletException {
        int id = Integer.parseInt(request.getParameter("id"));
        try {
            catAgeDAO.deleteCatAge(id);
            response.sendRedirect(request.getContextPath() + "/catage/");
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            listCatAges(request, response);
        }
    }
}