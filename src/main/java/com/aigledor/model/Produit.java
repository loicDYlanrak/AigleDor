package com.aigledor.model;

import java.math.BigDecimal;

public class Produit {
    private int id;
    private int idModele;
    private String modeleNom; 
    private int pointure;
    private int idCouleur;
    private String couleurNom; 
    private BigDecimal prix;
    private String image; // Nouveau champ
    
    public Produit() {}
    
    public Produit(int id, int idModele, int pointure, int idCouleur) {
        this.id = id;
        this.idModele = idModele;
        this.pointure = pointure;
        this.idCouleur = idCouleur;
    }
    
    // Getters et Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getIdModele() {
        return idModele;
    }
    
    public void setIdModele(int idModele) {
        this.idModele = idModele;
    }
    
    public String getModeleNom() {
        return modeleNom;
    }
    
    public void setModeleNom(String modeleNom) {
        this.modeleNom = modeleNom;
    }
    
    public int getPointure() {
        return pointure;
    }
    
    public void setPointure(int pointure) {
        this.pointure = pointure;
    }
    
    public int getIdCouleur() {
        return idCouleur;
    }
    
    public void setIdCouleur(int idCouleur) {
        this.idCouleur = idCouleur;
    }
    
    public String getCouleurNom() {
        return couleurNom;
    }
    
    public void setCouleurNom(String couleurNom) {
        this.couleurNom = couleurNom;
    }
    
    public BigDecimal getPrix() {
        return prix;
    }
    
    public void setPrix(BigDecimal prix) {
        this.prix = prix;
    }
    
    // Getter et Setter pour l'image
    public String getImage() {
        return image;
    }
    
    public void setImage(String image) {
        this.image = image;
    }
}