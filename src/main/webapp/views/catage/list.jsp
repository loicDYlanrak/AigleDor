<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Catégories d'Âge - Aigle d'Or</title>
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
                    <h1 class="h2 text-primary">Gestion des Catégories d'Âge</h1>
                    <a href="${pageContext.request.contextPath}/catage/add" class="btn btn-accent">
                        + Nouvelle Catégorie
                    </a>
                </div>
                
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>
                
                <div class="card mb-4">
                    <div class="card-header bg-info text-white">
                        <i class="bi bi-info-circle"></i> Informations
                    </div>
                    <div class="card-body">
                        <p class="mb-0">
                            Les catégories d'âge permettent de classifier les modèles par tranche d'âge.
                            Les plages d'âge ne doivent pas se chevaucher.
                        </p>
                    </div>
                </div>
                
                <div class="table-responsive">
                    <table id="catAgesTable" class="table table-striped table-hover">
                        <thead class="bg-primary text-white">
                            <tr>
                                <th>ID</th>
                                <th>Nom</th>
                                <th>Âge Minimum</th>
                                <th>Âge Maximum</th>
                                <th>Plage d'Âge</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${catAges}" var="catAge">
                                <tr>
                                    <td>${catAge.id}</td>
                                    <td>${catAge.nom}</strong></td>
                                    <td>${catAge.min} ans</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${catAge.max == 999}">
                                                et plus
                                            </c:when>
                                            <c:otherwise>
                                                ${catAge.max} ans
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <span class="badge bg-secondary">${catAge.min}</span>
                                        -
                                        <span class="badge bg-secondary">
                                            <c:choose>
                                                <c:when test="${catAge.max == 999}">+</c:when>
                                                <c:otherwise>${catAge.max}</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/catage/edit?id=${catAge.id}" 
                                           class="btn btn-sm btn-warning">Modifier</a>
                                        <button onclick="confirmDelete(${catAge.id}, '${catAge.nom}')" 
                                                class="btn btn-sm btn-danger">Supprimer</button>
                                    </td>
                                </tr>
                            </c:forEach>
                            
                            <c:if test="${empty catAges}">
                                <tr>
                                    <td colspan="6" class="text-center">Aucune catégorie d'âge trouvée</td>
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
            $('#catAgesTable').DataTable({
                language: {
                    url: 'https://cdn.datatables.net/plug-ins/1.13.4/i18n/fr-FR.json'
                },
                pageLength: 10,
                order: [[2, 'asc']] // Tri par âge minimum
            });
        });
        
        function confirmDelete(id, nom) {
            if (confirm('Êtes-vous sûr de vouloir supprimer la catégorie d\'âge "' + nom + '" ?\n\nAttention: Elle ne pourra pas être supprimée si elle est utilisée dans des modèles.')) {
                window.location.href = '${pageContext.request.contextPath}/catage/delete?id=' + id;
            }
        }
    </script>
</body>
</html>