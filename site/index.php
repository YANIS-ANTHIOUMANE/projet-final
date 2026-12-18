<?php
// Titre de la page, réutilisé dans la balise <title> et dans le <h1>
$titre = "Projet final : Linux, Git et Docker";
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?php echo $titre; ?></title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <h1><?php echo $titre; ?></h1>
        <nav>
            <a href="index.php">Accueil</a>
            <a href="contact.php">Contact</a>
        </nav>
    </header>
    <main>
        <h2>Bienvenue</h2>
        <p>Ce site est le projet final de notre équipe. Il est hébergé dans un conteneur Docker, déployé avec un script bash sur un serveur Linux, et chaque modification passe par une pull request GitHub.</p>
        <p>Date du jour : <?php echo date("d/m/Y"); ?></p>
        <p><a class="bouton" href="contact.php">Nous contacter</a></p>
    </main>
    <footer>
        <p>Projet réalisé à deux dans le cadre du module Linux et environnement de développement IA.</p>
    </footer>
</body>
</html>
