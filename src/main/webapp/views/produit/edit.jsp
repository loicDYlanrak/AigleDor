<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Modifier un Produit - Aigle d'Or</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    </head>
    <body>
        <div class="container-fluid">
            <div class="row">
                <jsp:include page="/views/includes/sidebar.jsp" />

                <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
                    <jsp:include page="/views/includes/header.jsp" />

                    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3">
                        <h1 class="h2 text-primary">Modifier le Produit</h1>
                        <a href="${pageContext.request.contextPath}/produit/" class="btn btn-secondary">Retour</a>
                    </div>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            ${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>

                    <div class="card">
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/produit/update" method="post" id="produitForm" enctype="multipart/form-data">
                                <input type="hidden" name="id" value="${produit.id}">

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="idModele" class="form-label">Modèle <span class="text-danger">*</span></label>
                                        <select class="form-select" id="idModele" name="idModele" required>
                                            <option value="">Sélectionnez un modèle</option>
                                            <c:forEach items="${modeles}" var="modele">
                                                <option value="${modele.id}" ${modele.id == produit.idModele ? 'selected' : ''}>
                                                    ${modele.nom}
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label for="image" class="form-label">Image du produit</label>
                                        <input type="file" class="form-control" id="image" name="image" accept="image/*">
                                        <div class="form-text">Laissez vide pour conserver l'image actuelle</div>

                                        <c:if test="${not empty produit.image}">
                                            <div class="mt-2">
                                                <img src="${pageContext.request.contextPath}/${produit.image}"
                                                alt="Image actuelle" style="max-width: 100px; max-height: 100px;">
                                                <p class="text-muted small mt-1">Image actuelle</p>
                                            </div>
                                        </c:if>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label for="pointure" class="form-label">Pointure <span class="text-danger">*</span></label>
                                        <select class="form-select" id="pointure" name="pointure" required>
                                            <option value="">Sélectionnez une pointure</option>
                                            <option value="35" ${35 == produit.pointure ? 'selected' : ''}>35</option>
                                            <option value="36" ${36 == produit.pointure ? 'selected' : ''}>36</option>
                                            <option value="37" ${37 == produit.pointure ? 'selected' : ''}>37</option>
                                            <option value="38" ${38 == produit.pointure ? 'selected' : ''}>38</option>
                                            <option value="39" ${39 == produit.pointure ? 'selected' : ''}>39</option>
                                            <option value="40" ${40 == produit.pointure ? 'selected' : ''}>40</option>
                                            <option value="41" ${41 == produit.pointure ? 'selected' : ''}>41</option>
                                            <option value="42" ${42 == produit.pointure ? 'selected' : ''}>42</option>
                                            <option value="43" ${43 == produit.pointure ? 'selected' : ''}>43</option>
                                            <option value="44" ${44 == produit.pointure ? 'selected' : ''}>44</option>
                                            <option value="45" ${45 == produit.pointure ? 'selected' : ''}>45</option>
                                            <option value="46" ${46 == produit.pointure ? 'selected' : ''}>46</option>
                                        </select>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label for="idCouleur" class="form-label">Couleur <span class="text-danger">*</span></label>
                                        <select class="form-select" id="idCouleur" name="idCouleur" required>
                                            <option value="">Sélectionnez une couleur</option>
                                            <c:forEach items="${couleurs}" var="couleur">
                                                <option value="${couleur.id}" ${couleur.id == produit.idCouleur ? 'selected' : ''}>
                                                    ${couleur.nom}
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </div>

                                    <div class="col-md-6 mb-3">
                                        <label for="prix" class="form-label">Prix (Ar) <span class="text-danger">*</span></label>
                                        <input type="number" class="form-control" id="prix" name="prix"
                                        step="100" min="0" value="<fmt:formatNumber value='${produit.prix}' groupingUsed='false'/>" required>
                                        <div class="form-text">Prix en Ariary (MGA)</div>
                                    </div>
                                </div>

                                <hr>

                                <div class="mt-3">
                                    <button type="submit" class="btn btn-primary">Mettre à jour</button>
                                    <a href="${pageContext.request.contextPath}/produit/" class="btn btn-secondary">Annuler</a>
                                </div>
                            </form>
                        </div>
                    </div>

                    <jsp:include page="/views/includes/footer.jsp" />
                </main>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            // Validation du formulaire
            document.getElementById('produitForm').addEventListener('submit', function(e) {
                const prix = document.getElementById('prix').value;
                if (prix <= 0) {
                    e.preventDefault();
                    alert('Le prix doit être supérieur à 0');
                    return false;
                }
            });
        </script>
    </body>
</html>