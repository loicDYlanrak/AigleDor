<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Gestion des Produits - Aigle d'Or</title>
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
                        <h1 class="h2 text-primary">Gestion des Produits</h1>
                        <a href="${pageContext.request.contextPath}/produit/add" class="btn btn-accent">
                            + Nouveau Produit
                        </a>
                    </div>

                    <div class="table-responsive">
                        <table id="produitsTable" class="table table-striped table-hover">
                            <thead class="bg-primary text-white">
                                <tr>
                                    <th>ID</th>
                                    <th>Image</th>  <!-- Nouvelle colonne -->
                                    <th>Modèle</th>
                                    <th>Pointure</th>
                                    <th>Couleur</th>
                                    <th>Prix (Ar)</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${produits}" var="produit">
                                    <tr>
                                        <td>${produit.id}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty produit.image}">
                                                    <img src="${pageContext.request.contextPath}/${produit.image}"
                                                    alt="Produit" style="width: 50px; height: 50px; object-fit: cover;">
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">Pas d'image</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${produit.modeleNom}</td>
                                        <td>${produit.pointure}</td>
                                        <td>
                                            <span style="display:inline-block; width:20px; height:20px; background-color:${produit.couleurNom}; border:1px solid #ddd; margin-right:5px;"></span>
                                            ${produit.couleurNom}
                                        </td>
                                        <td>
                                            <fmt:formatNumber value="${produit.prix}" type="number" groupingUsed="true"/>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/produit/edit?id=${produit.id}"
                                            class="btn btn-sm btn-warning">Modifier</a>
                                            <button onclick="confirmDelete(${produit.id})"
                                            class="btn btn-sm btn-danger">Supprimer</button>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty produits}">
                                    <tr>
                                        <td colspan="7" class="text-center">Aucun produit trouvé</td>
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
                $('#produitsTable').DataTable({
                    language: {
                        url: 'https://cdn.datatables.net/plug-ins/1.13.4/i18n/fr-FR.json'
                    },
                    pageLength: 10,
                    order: [[0, 'desc']]
                });
            });
            
            function confirmDelete(id) {
                if (confirm('Êtes-vous sûr de vouloir supprimer ce produit ? Cette action supprimera également son tarif associé.')) {
                    window.location.href = '${pageContext.request.contextPath}/produit/delete?id=' + id;
                }
            }
        </script>
    </body>
</html>