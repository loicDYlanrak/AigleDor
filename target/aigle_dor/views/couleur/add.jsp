<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter une Couleur - Aigle d'Or</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-colorpicker/3.4.0/css/bootstrap-colorpicker.min.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <jsp:include page="/views/includes/sidebar.jsp" />
            
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
                <jsp:include page="/views/includes/header.jsp" />
                
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3">
                    <h1 class="h2 text-primary">Ajouter une Couleur</h1>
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
                        <form action="${pageContext.request.contextPath}/couleur/insert" method="post" id="couleurForm">
                            <div class="mb-3">
                                <label for="nom" class="form-label">Nom/Couleur <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <input type="text" class="form-control" id="nom" name="nom" 
                                           placeholder="Exemple: #FF0000, Rouge, Bleu" required>
                                    <span class="input-group-text" id="colorPreview" style="width: 50px;"></span>
                                </div>
                                <div class="form-text">
                                    Vous pouvez entrer soit le nom de la couleur (Rouge, Bleu, Vert) soit son code hexadécimal (#FF0000, #0000FF)
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Aperçu de la couleur</label>
                                <div id="livePreview" style="width: 100%; height: 100px; border: 2px solid #ddd; border-radius: 10px;"></div>
                            </div>
                            
                            <button type="submit" class="btn btn-primary">Enregistrer</button>
                            <a href="${pageContext.request.contextPath}/couleur/" class="btn btn-secondary">Annuler</a>
                        </form>
                    </div>
                </div>
                
                <jsp:include page="/views/includes/footer.jsp" />
            </main>
        </div>
    </div>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Aperçu en direct de la couleur
        const nomInput = document.getElementById('nom');
        const livePreview = document.getElementById('livePreview');
        const colorPreview = document.getElementById('colorPreview');
        
        function updateColorPreview() {
            let colorValue = nomInput.value.trim();
            
            // Si c'est un nom de couleur commun ou un code hexadécimal
            if (colorValue) {
                livePreview.style.backgroundColor = colorValue;
                colorPreview.style.backgroundColor = colorValue;
            } else {
                livePreview.style.backgroundColor = '#ffffff';
                colorPreview.style.backgroundColor = '#ffffff';
            }
        }
        
        nomInput.addEventListener('input', updateColorPreview);
        updateColorPreview();
        
        // Validation du formulaire
        document.getElementById('couleurForm').addEventListener('submit', function(e) {
            const nom = document.getElementById('nom').value.trim();
            if (nom === '') {
                e.preventDefault();
                alert('Veuillez entrer un nom de couleur');
                return false;
            }
        });
    </script>
</body>
</html>