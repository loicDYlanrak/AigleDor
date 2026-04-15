package com.aigledor.controller;

import com.aigledor.dao.*;
import com.aigledor.model.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/produit/*")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class ProduitController extends HttpServlet {
    private ProduitDAO produitDAO;
    private ModeleDAO modeleDAO;
    private CouleurDAO couleurDAO;

    @Override
    public void init() {
        produitDAO = new ProduitDAO();
        modeleDAO = new ModeleDAO();
        couleurDAO = new CouleurDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String pathInfo = request.getPathInfo();

        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                listProduits(request, response);
            } else if (pathInfo.equals("/add")) {
                showAddForm(request, response);
            } else if (pathInfo.equals("/edit")) {
                showEditForm(request, response);
            } else if (pathInfo.equals("/delete")) {
                deleteProduit(request, response);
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
                insertProduit(request, response);
            } else if (pathInfo.equals("/update")) {
                updateProduit(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void listProduits(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Produit> produits = produitDAO.getAllProduits();
        request.setAttribute("produits", produits);
        request.getRequestDispatcher("/views/produit/list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        // Charger les listes pour les selects
        List<Modele> modeles = modeleDAO.getAllModeles();
        List<Couleur> couleurs = couleurDAO.getAllCouleurs();

        request.setAttribute("modeles", modeles);
        request.setAttribute("couleurs", couleurs);
        request.getRequestDispatcher("/views/produit/add.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Produit produit = produitDAO.getProduit(id);
        List<Modele> modeles = modeleDAO.getAllModeles();
        List<Couleur> couleurs = couleurDAO.getAllCouleurs();

        request.setAttribute("produit", produit);
        request.setAttribute("modeles", modeles);
        request.setAttribute("couleurs", couleurs);
        request.getRequestDispatcher("/views/produit/edit.jsp").forward(request, response);
    }

    private void insertProduit(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        try {
            int idModele = Integer.parseInt(request.getParameter("idModele"));
            int pointure = Integer.parseInt(request.getParameter("pointure"));
            int idCouleur = Integer.parseInt(request.getParameter("idCouleur"));
            BigDecimal prix = new BigDecimal(request.getParameter("prix"));

            // Gestion de l'upload d'image
            String imagePath = null;
            Part filePart = request.getPart("image");
            if (filePart != null && filePart.getSize() > 0) {
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator
                        + "products";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }
                imagePath = saveUploadedFile(filePart, uploadPath);
            }

            // Vérifier si le produit existe déjà
            if (produitDAO.produitExists(idModele, pointure, idCouleur)) {
                request.setAttribute("error", "Ce produit existe déjà (même modèle, pointure et couleur)");
                List<Modele> modeles = modeleDAO.getAllModeles();
                List<Couleur> couleurs = couleurDAO.getAllCouleurs();
                request.setAttribute("modeles", modeles);
                request.setAttribute("couleurs", couleurs);
                request.getRequestDispatcher("/views/produit/add.jsp").forward(request, response);
                return;
            }

            Produit produit = new Produit();
            produit.setIdModele(idModele);
            produit.setPointure(pointure);
            produit.setIdCouleur(idCouleur);
            produit.setImage(imagePath);

            produitDAO.addProduit(produit, prix);
            response.sendRedirect(request.getContextPath() + "/produit/");

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Veuillez remplir tous les champs correctement");
            List<Modele> modeles = modeleDAO.getAllModeles();
            List<Couleur> couleurs = couleurDAO.getAllCouleurs();
            request.setAttribute("modeles", modeles);
            request.setAttribute("couleurs", couleurs);
            request.getRequestDispatcher("/views/produit/add.jsp").forward(request, response);
        }
    }

    // Modifiez updateProduit
    private void updateProduit(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            int idModele = Integer.parseInt(request.getParameter("idModele"));
            int pointure = Integer.parseInt(request.getParameter("pointure"));
            int idCouleur = Integer.parseInt(request.getParameter("idCouleur"));
            BigDecimal prix = new BigDecimal(request.getParameter("prix"));

            // Gestion de l'upload d'image
            String imagePath = null;
            Part filePart = request.getPart("image");
            if (filePart != null && filePart.getSize() > 0) {
                String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator
                        + "products";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }
                imagePath = saveUploadedFile(filePart, uploadPath);
            } else {
                // Conserver l'image existante
                Produit existingProduit = produitDAO.getProduit(id);
                imagePath = existingProduit.getImage();
            }

            Produit produit = new Produit();
            produit.setId(id);
            produit.setIdModele(idModele);
            produit.setPointure(pointure);
            produit.setIdCouleur(idCouleur);
            produit.setImage(imagePath);

            produitDAO.updateProduit(produit, prix);
            response.sendRedirect(request.getContextPath() + "/produit/");

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Veuillez remplir tous les champs correctement");
            int id = Integer.parseInt(request.getParameter("id"));
            Produit produit = produitDAO.getProduit(id);
            List<Modele> modeles = modeleDAO.getAllModeles();
            List<Couleur> couleurs = couleurDAO.getAllCouleurs();
            request.setAttribute("produit", produit);
            request.setAttribute("modeles", modeles);
            request.setAttribute("couleurs", couleurs);
            request.getRequestDispatcher("/views/produit/edit.jsp").forward(request, response);
        }
    }

    private void deleteProduit(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        produitDAO.deleteProduit(id);
        response.sendRedirect(request.getContextPath() + "/produit/");
    }

    private String saveUploadedFile(Part filePart, String uploadDir) throws IOException {
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();

        if (fileName != null && !fileName.isEmpty()) {
            // Générer un nom unique pour l'image
            String uniqueFileName = System.currentTimeMillis() + "_" + fileName;
            String filePath = uploadDir + File.separator + uniqueFileName;

            // Sauvegarder le fichier
            filePart.write(filePath);

            return "uploads/products/" + uniqueFileName; // Chemin relatif pour la BDD
        }
        return null;
    }
}