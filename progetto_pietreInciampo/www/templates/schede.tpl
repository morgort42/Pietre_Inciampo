<?php
/** @var $titolo...*/
?>

<title><?= $titolo ?></title>

<main>
    <h1><?= $titolo ?></h1>

    <p> Questo progetto è stato realizzato per la giornata della posa di una pietra d'inciampo a Brescia prevista nel gennaio 2027. <br>
        Lo scopo del progetto è quello di creare un sito online in cui si elencano le varie pietre d'inciampo depositate nelle zone di Brescia. <br>
        Per ogni deportato si carica una pagina personale in cui sono inserite le seguenti informazioni: nome del deportato, foto della pietra d'inciampo, descrizione del deportato e alcune fotografie dell'abitazione in cui ha vissuto prima della deportazione. <br>
        Alla fine di ogni pagina è stato creato un bottone per poter reindirizzare alla pagina principale.
    </p>

    <ul>
        <?php foreach ($persone as $key => $persona): ?>
        <li><a href="scheda.php?id=<?= $key ?>"><?= $persona['nome'] . ' ' . $persona['cognome'] ?></a></li>
        <?php endforeach; ?>
    </ul>


</main>
