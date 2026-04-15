<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Couleurs - Aigle d'Or</title>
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
                    <h1 class="h2 text-primary">Gestion des Couleurs</h1>
                    <a href="${pageContext.request.contextPath}/couleur/add" class="btn btn-accent">
                        + Nouvelle Couleur
                    </a>
                </div>
                
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                
                <div class="table-responsive">
                    <table id="couleursTable" class="table table-striped table-hover">
                        <thead class="bg-primary text-white">
                            <tr>
                                <th>ID</th>
                                <th>Nom de la Couleur</th>
                                <th>Aperçu</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${couleurs}" var="couleur">
                                <tr>
                                    <td>${couleur.id}</td>
                                    <td>${couleur.nom}</td>
                                    <td>
                                        <div style="width: 50px; height: 30px; background-color: ${couleur.nom}; border: 1px solid #ddd; border-radius: 5px;"></div>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/couleur/edit?id=${couleur.id}" 
                                           class="btn btn-sm btn-warning">Modifier</a>
                                        <button onclick="confirmDelete(${couleur.id})" 
                                                class="btn btn-sm btn-danger">Supprimer</button>
                                    </td>
                                </tr>
                            </c:forEach>
                            
                            <c:if test="${empty couleurs}">
                                <tr>
                                    <td colspan="4" class="text-center">Aucune couleur trouvée</td>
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
            $('#couleursTable').DataTable({
                language: {
                    url: 'https://cdn.datatables.net/plug-ins/1.13.4/i18n/fr-FR.json'
                },
                pageLength: 10
            });
        });
        
        function confirmDelete(id) {
            if (confirm('Êtes-vous sûr de vouloir supprimer cette couleur ?\nAttention: Elle ne pourra pas être supprimée si elle est utilisée dans des produits.')) {
                window.location.href = '${pageContext.request.contextPath}/couleur/delete?id=' + id;
            }
        }
    </script>
</body>
</html>