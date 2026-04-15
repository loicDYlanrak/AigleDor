CREATE DATABASE IF NOT EXISTS aigle_dor_madagascar;
USE aigle_dor_madagascar;

CREATE TABLE genre (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE catAge (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    min INT NOT NULL,
    max INT NOT NULL
);

CREATE TABLE couleur (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE modele (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    idGenre INT NOT NULL,
    idCatAge INT NOT NULL,
    FOREIGN KEY (idGenre) REFERENCES genre(id),
    FOREIGN KEY (idCatAge) REFERENCES catAge(id)
);

CREATE TABLE produits (
    id INT PRIMARY KEY AUTO_INCREMENT,
    idModele INT NOT NULL,
    pointure INT NOT NULL,
    idCouleur INT NOT NULL,
    FOREIGN KEY (idModele) REFERENCES modele(id),
    FOREIGN KEY (idCouleur) REFERENCES couleur(id)
);

ALTER TABLE produits 
ADD COLUMN image VARCHAR(255);

CREATE TABLE tarif (
    id INT PRIMARY KEY AUTO_INCREMENT,
    idProduit INT NOT NULL,
    Prix DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (idProduit) REFERENCES produits(id)
);

