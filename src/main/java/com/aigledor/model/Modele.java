package com.aigledor.model;

public class Modele {
    private int id;
    private String nom;
    private int idGenre;
    private String genreNom;
    private int idCatAge;
    private String catAgeNom;
    
    public Modele() {}
    
    public Modele(int id, String nom, int idGenre, int idCatAge) {
        this.id = id;
        this.nom = nom;
        this.idGenre = idGenre;
        this.idCatAge = idCatAge;
    }
    
    // Getters et Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getNom() {
        return nom;
    }
    
    public void setNom(String nom) {
        this.nom = nom;
    }
    
    public int getIdGenre() {
        return idGenre;
    }
    
    public void setIdGenre(int idGenre) {
        this.idGenre = idGenre;
    }
    
    public String getGenreNom() {
        return genreNom;
    }
    
    public void setGenreNom(String genreNom) {
        this.genreNom = genreNom;
    }
    
    public int getIdCatAge() {
        return idCatAge;
    }
    
    public void setIdCatAge(int idCatAge) {
        this.idCatAge = idCatAge;
    }
    
    public String getCatAgeNom() {
        return catAgeNom;
    }
    
    public void setCatAgeNom(String catAgeNom) {
        this.catAgeNom = catAgeNom;
    }
}