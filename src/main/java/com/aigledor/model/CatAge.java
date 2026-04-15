package com.aigledor.model;

public class CatAge {
    private int id;
    private String nom;
    private int min;
    private int max;
    
    public CatAge() {}
    
    public CatAge(int id, String nom, int min, int max) {
        this.id = id;
        this.nom = nom;
        this.min = min;
        this.max = max;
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
    
    public int getMin() {
        return min;
    }
    
    public void setMin(int min) {
        this.min = min;
    }
    
    public int getMax() {
        return max;
    }
    
    public void setMax(int max) {
        this.max = max;
    }
    
    // Méthode utilitaire pour obtenir la plage d'âge formatée
    public String getPlage() {
        if (max == Integer.MAX_VALUE) {
            return min + " ans et plus";
        }
        return min + " - " + max + " ans";
    }
    
    @Override
    public String toString() {
        return nom + " (" + getPlage() + ")";
    }
}