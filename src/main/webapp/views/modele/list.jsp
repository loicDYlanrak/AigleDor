<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Modèles - Aigle d'Or</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <jsp:include page="/views/includes/sidebar.jsp" />
            
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
                <jsp:include page="/views/includes/header.jsp" />
                
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3">
                    <h1 class="h2 text-primary">Gestion des Modèles</h1>
                    <a href="${pageContext.request.contextPath}/modele/add" class="btn btn-accent">
                        + Nouveau Modèle
                    </a>
                </div>
                
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                
                <div class="table-responsive">
                    <table id="modelesTable" class="table table-striped table-hover">
                        <thead class="bg-primary text-white">
                            <tr>
                                <th>ID</th>
                                <th>Nom du Modèle</th>
                                <th>Genre</th>
                                <th>Catégorie d'Âge</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${modeles}" var="modele">
                                <tr>
                                    <td>${modele.id}</td>
                                    <td>${modele.nom}</td>
                                    <td>${modele.genreNom}</td>
                                    <td>${modele.catAgeNom}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/modele/edit?id=${modele.id}" 
                                           class="btn btn-sm btn-warning">Modifier</a>
                                        <button onclick="confirmDelete(${modele.id})" 
                                                class="btn btn-sm btn-danger">Supprimer</button>
                                    </td>
                                </tr>
                            </c:forEach>
                            
                            <c:if test="${empty modeles}">
                                <tr>
                                    <td colspan="5" class="text-center">Aucun modèle trouvé</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
                
                <jsp:include page="/views/includes/footer.jsp" />
            </main>
        </div>
    </div>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
    
    <script>
        $(document).ready(function() {
            $('#modelesTable').DataTable({
                language: {
                    url: 'https://cdn.datatables.net/plug-ins/1.13.4/i18n/fr-FR.json'
                },
                pageLength: 10
            });
        });
        
        function confirmDelete(id) {
            if (confirm('Êtes-vous sûr de vouloir supprimer ce modèle ?\nAttention: Il ne pourra pas être supprimé s\'il est utilisé dans des produits.')) {
                window.location.href = '${pageContext.request.contextPath}/modele/delete?id=' + id;
            }
        }
    </script>
</body>
</html>