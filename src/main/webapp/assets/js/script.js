// Scripts personnalisés pour Aigle d'Or Madagascar

document.addEventListener('DOMContentLoaded', function() {
    // Ajouter la classe active au lien de navigation courant
    const currentPath = window.location.pathname;
    const navLinks = document.querySelectorAll('.sidebar .nav-link');
    
    navLinks.forEach(link => {
        if (currentPath.includes(link.getAttribute('href'))) {
            link.classList.add('active');
        }
    });
    
    // Auto-hide alerts après 5 secondes
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(alert => {
        setTimeout(() => {
            alert.style.transition = 'opacity 0.5s';
            alert.style.opacity = '0';
            setTimeout(() => alert.remove(), 500);
        }, 5000);
    });
});

// Fonction utilitaire pour formater les dates
function formatDate(date) {
    return new Date(date).toLocaleDateString('fr-FR');
}

// Fonction pour confirmer la suppression
function confirmAction(message) {
    return confirm(message || 'Êtes-vous sûr de vouloir effectuer cette action ?');
}