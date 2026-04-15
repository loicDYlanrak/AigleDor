SELECT 
    p.id AS produit_id,
    m.nom AS modele,
    g.nom AS genre,
    ca.nom AS categorie_age,
    c.nom AS couleur,
    p.pointure,
    t.Prix
FROM produits p
JOIN modele m ON p.idModele = m.id
JOIN genre g ON m.idGenre = g.id
JOIN catAge ca ON m.idCatAge = ca.id
JOIN couleur c ON p.idCouleur = c.id
JOIN tarif t ON p.id = t.idProduit
ORDER BY m.nom, p.pointure;

SELECT 
    m.nom AS modele,
    c.nom AS couleur,
    p.pointure,
    t.Prix
FROM produits p
JOIN modele m ON p.idModele = m.id
JOIN genre g ON m.idGenre = g.id
JOIN catAge ca ON m.idCatAge = ca.id
JOIN couleur c ON p.idCouleur = c.id
JOIN tarif t ON p.id = t.idProduit
WHERE g.nom = 'Homme' AND ca.nom = 'Adulte';

SELECT 
    g.nom AS genre,
    ca.nom AS categorie_age,
    MIN(t.Prix) AS prix_min,
    MAX(t.Prix) AS prix_max,
    AVG(t.Prix) AS prix_moyen
FROM produits p
JOIN modele m ON p.idModele = m.id
JOIN genre g ON m.idGenre = g.id
JOIN catAge ca ON m.idCatAge = ca.id
JOIN tarif t ON p.id = t.idProduit
GROUP BY g.nom, ca.nom
ORDER BY g.nom, ca.nom;