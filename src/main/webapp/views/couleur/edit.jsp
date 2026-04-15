<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier une Couleur - Aigle d'Or</title>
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
                    <h1 class="h2 text-primary">Modifier la Couleur</h1>
                    <a href="${pageContext.request.contextPath}/couleur/" class="btn btn-secondary">Retour</a>
                </div>
                
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                
                <div class="card">
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/couleur/update" method="post">
                            <input type="hidden" name="id" value="${couleur.id}">
                            
                            <div class="mb-3">
                                <label for="nom" class="form-label">Nom de la Couleur <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <input type="text" class="form-control" id="nom" name="nom" 
                                           value="${couleur.nom}" required>
                                    <span class="input-group-text" id="colorPreview" style="width: 50px; background-color: ${couleur.nom};"></span>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Aperçu de la couleur</label>
                                <div id="livePreview" style="width: 100%; height: 100px; border: 2px solid #ddd; border-radius: 10px; background-color: ${couleur.nom};"></div>
                            </div>
                            
                            <button type="submit" class="btn btn-primary">Mettre à jour</button>
                            <a href="${pageContext.request.contextPath}/couleur/" class="btn btn-secondary">Annuler</a>
                        </form>
                    </div>
                </div>
                
                <jsp:include page="/views/includes/footer.jsp" />
            </main>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        const nomInput = document.getElementById('nom');
        const livePreview = document.getElementById('livePreview');
        const colorPreview = document.getElementById('colorPreview');
        
        function updateColorPreview() {
            let colorValue = nomInput.value.trim();
            if (colorValue) {
                livePreview.style.backgroundColor = colorValue;
                colorPreview.style.backgroundColor = colorValue;
            }
        }
        
        nomInput.addEventListener('input', updateColorPreview);
    </script>
</body>
</html>