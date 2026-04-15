<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier un Genre - Aigle d'Or</title>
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
                    <h1 class="h2 text-primary">Modifier le Genre</h1>
                    <a href="${pageContext.request.contextPath}/genre/" class="btn btn-secondary">Retour</a>
                </div>
                
                <div class="card">
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/genre/update" method="post">
                            <input type="hidden" name="id" value="${genre.id}">
                            
                            <div class="mb-3">
                                <label for="nom" class="form-label">Nom du Genre</label>
                                <input type="text" class="form-control" id="nom" name="nom" 
                                       value="${genre.nom}" required>
                            </div>
                            
                            <button type="submit" class="btn btn-primary">Mettre à jour</button>
                            <a href="${pageContext.request.contextPath}/genre/" class="btn btn-secondary">Annuler</a>
                        </form>
                    </div>
                </div>
                
                <jsp:include page="/views/includes/footer.jsp" />
            </main>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>