<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<nav class="col-md-3 col-lg-2 d-md-block bg-sidebar sidebar">
    <div class="position-sticky pt-3">
        <div class="text-center mb-4">
            <%-- <h4 class="text" id="tilteLa">Aigle d'Or</h4>
            <small class="text-secondary">Madagascar</small> --%>
            <img src="${pageContext.request.contextPath}/assets/images/logoAigleDor.PNG" alt="Logo Aigle d'Or" class="img-fluid" style="max-width: 150px;">
        </div>
        <ul class="nav flex-column">
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/home.jsp">
                    <span data-feather="home"></span>
                    Accueil
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/genre/">
                    <span data-feather="grid"></span>
                    Genres
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <span data-feather="users"></span>
                    Catégories d'âge
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/couleur/">
                    <span data-feather="droplet"></span>
                    Couleurs
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/modele/">
                    <span data-feather="shopping-bag"></span>
                    Modèles
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="${pageContext.request.contextPath}/produit/">
                    <span data-feather="package"></span>
                    Produits
                </a>
            </li>
        </ul>
    </div>
</nav>

<style>
.bg-sidebar {
    background-color: #8C0821;
    min-height: 100vh;
}
.sidebar .nav-link {
    color: #F2F2F2;
    padding: 0.75rem 1rem;
    transition: all 0.3s;
}
.sidebar .nav-link:hover {
    background-color: #BF7E8A;
    color: white;
}
.sidebar .nav-link.active {
    background-color: #D9731A;
}

#tilteLa {
    font-family: 'Georgia', serif;
    font-size: 1.8rem;
    letter-spacing: 1px;
    color: #F2F2F2;
}
</style>