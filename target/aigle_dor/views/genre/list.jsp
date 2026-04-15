<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Genres - Aigle d'Or</title>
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
                    <h1 class="h2 text-primary">Gestion des Genres</h1>
                    <a href="${pageContext.request.contextPath}/genre/add" class="btn btn-accent">
                        + Nouveau Genre
                    </a>
                </div>
                
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead class="bg-primary text-white">
                            <tr>
                                <th>ID</th>
                                <th>Nom du Genre</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${genres}" var="genre">
                                <tr>
                                    <td>${genre.id}</td>
                                    <td>${genre.nom}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/genre/edit?id=${genre.id}" 
                                           class="btn btn-sm btn-warning">Modifier</a>
                                        <button onclick="confirmDelete(${genre.id})" 
                                                class="btn btn-sm btn-danger">Supprimer</button>
                                    </td>
                                </tr>
                            </c:forEach>
                            
                            <c:if test="${empty genres}">
                                <tr>
                                    <td colspan="3" class="text-center">Aucun genre trouvé</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
                
                <jsp:include page="/views/includes/footer.jsp" />
            </main>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
    
    <script>
        function confirmDelete(id) {
            if (confirm('Êtes-vous sûr de vouloir supprimer ce genre ?')) {
                window.location.href = '${pageContext.request.contextPath}/genre/delete?id=' + id;
            }
        }
    </script>
</body>
</html>