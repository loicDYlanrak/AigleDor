<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier une Catégorie d'Âge - Aigle d'Or</title>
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
                    <h1 class="h2 text-primary">Modifier la Catégorie d'Âge</h1>
                    <a href="${pageContext.request.contextPath}/catage/" class="btn btn-secondary">Retour</a>
                </div>
                
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                
                <div class="card">
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/catage/update" method="post" id="catAgeForm">
                            <input type="hidden" name="id" value="${catAge.id}">
                            
                            <div class="mb-3">
                                <label for="nom" class="form-label">Nom de la Catégorie <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" id="nom" name="nom" 
                                       value="${catAge.nom}" required>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="min" class="form-label">Âge Minimum (années) <span class="text-danger">*</span></label>
                                    <input type="number" class="form-control" id="min" name="min" 
                                           min="0" max="150" value="${catAge.min}" required>
                                </div>
                                
                                <div class="col-md-6 mb-3">
                                    <label for="max" class="form-label">Âge Maximum (années) <span class="text-danger">*</span></label>
                                    <input type="number" class="form-control" id="max" name="max" 
                                           min="0" max="150" value="${catAge.max}" required>
                                    <div class="form-text">Utilisez 999 pour "et plus"</div>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Aperçu de la plage</label>
                                <div class="alert alert-info" id="plagePreview">
                                    <strong>Plage actuelle:</strong> 
                                    <c:choose>
                                        <c:when test="${catAge.max >= 999}">
                                            ${catAge.min} ans et plus
                                        </c:when>
                                        <c:otherwise>
                                            ${catAge.min} - ${catAge.max} ans
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            
                            <div class="alert alert-warning">
                                <strong>Attention:</strong> La modification de cette plage d'âge peut affecter les modèles qui y sont associés.
                                Assurez-vous que la nouvelle plage ne chevauche pas d'autres catégories.
                            </div>
                            
                            <button type="submit" class="btn btn-primary">Mettre à jour</button>
                            <a href="${pageContext.request.contextPath}/catage/" class="btn btn-secondary">Annuler</a>
                        </form>
                    </div>
                </div>
                
                <jsp:include page="/views/includes/footer.jsp" />
            </main>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        const minInput = document.getElementById('min');
        const maxInput = document.getElementById('max');
        const plagePreview = document.getElementById('plagePreview');
        
        function updatePlagePreview() {
            let min = parseInt(minInput.value) || 0;
            let max = parseInt(maxInput.value) || 0;
            
            let plageText = '';
            if (max >= 999) {
                plageText = min + ' ans et plus';
            } else if (max <= min) {
                plageText = min + ' ans';
            } else {
                plageText = min + ' - ' + max + ' ans';
            }
            
            plagePreview.innerHTML = '<strong>Nouvelle plage:</strong> ' + plageText;
        }
        
        minInput.addEventListener('input', function() {
            let min = parseInt(minInput.value) || 0;
            let max = parseInt(maxInput.value) || 0;
            
            if (min > max && max < 999) {
                maxInput.value = min;
            }
            updatePlagePreview();
        });
        
        maxInput.addEventListener('input', function() {
            let min = parseInt(minInput.value) || 0;
            let max = parseInt(maxInput.value) || 0;
            
            if (max < min && max < 999) {
                minInput.value = max;
            }
            updatePlagePreview();
        });
        
        updatePlagePreview();
        
        // Validation du formulaire
        document.getElementById('catAgeForm').addEventListener('submit', function(e) {
            const nom = document.getElementById('nom').value.trim();
            const min = parseInt(document.getElementById('min').value);
            const max = parseInt(document.getElementById('max').value);
            
            if (nom === '') {
                e.preventDefault();
                alert('Veuillez entrer un nom pour la catégorie');
                return false;
            }
            
            if (isNaN(min) || isNaN(max)) {
                e.preventDefault();
                alert('Veuillez entrer des âges valides');
                return false;
            }
            
            if (min < 0) {
                e.preventDefault();
                alert('L\'âge minimum ne peut pas être négatif');
                return false;
            }
            
            if (max < min && max !== 999) {
                e.preventDefault();
                alert('L\'âge maximum doit être supérieur ou égal à l\'âge minimum');
                return false;
            }
        });
    </script>
</body>
</html>