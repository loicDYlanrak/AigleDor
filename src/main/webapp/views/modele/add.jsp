<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un Modèle - Aigle d'Or</title>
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
                    <h1 class="h2 text-primary">Ajouter un Modèle</h1>
                    <a href="${pageContext.request.contextPath}/modele/" class="btn btn-secondary">Retour</a>
                </div>
                
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                
                <div class="card">
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/modele/insert" method="post" id="modeleForm">
                            <div class="mb-3">
                                <label for="nom" class="form-label">Nom du Modèle <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" id="nom" name="nom" 
                                       placeholder="Exemple: Basket Sport, Sandales Premium" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="idGenre" class="form-label">Genre <span class="text-danger">*</span></label>
                                <select class="form-select" id="idGenre" name="idGenre" required>
                                    <option value="">Sélectionnez un genre</option>
                                    <c:forEach items="${genres}" var="genre">
                                        <option value="${genre.id}">${genre.nom}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            
                            <div class="mb-3">
                                <label for="idCatAge" class="form-label">Catégorie d'Âge <span class="text-danger">*</span></label>
                                <select class="form-select" id="idCatAge" name="idCatAge" required>
                                    <option value="">Sélectionnez une catégorie d'âge</option>
                                    <c:forEach items="${catAges}" var="catAge">
                                        <option value="${catAge.id}">
                                            ${catAge.nom} (${catAge.min} - ${catAge.max} ans)
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                            
                            <div class="alert alert-info">
                                <strong>Information:</strong> Un modèle est défini par son nom, son genre et sa catégorie d'âge.
                                Par exemple: "Basket Sport" pour "Homme" âgé de "18-35 ans".
                            </div>
                            
                            <button type="submit" class="btn btn-primary">Enregistrer</button>
                            <a href="${pageContext.request.contextPath}/modele/" class="btn btn-secondary">Annuler</a>
                        </form>
                    </div>
                </div>
                
                <jsp:include page="/views/includes/footer.jsp" />
            </main>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        document.getElementById('modeleForm').addEventListener('submit', function(e) {
            const nom = document.getElementById('nom').value.trim();
            if (nom === '') {
                e.preventDefault();
                alert('Veuillez entrer un nom de modèle');
                return false;
            }
        });
    </script>
</body>
</html>