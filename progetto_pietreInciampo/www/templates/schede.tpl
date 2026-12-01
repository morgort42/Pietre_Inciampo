<?php
/** @var $titolo...*/
?>

<title><?= $titolo ?></title>

<main>
    <h1><?= $titolo ?></h1>
    <ul>
        <?php foreach ($persone as $key => $persona): ?>
        <li><a href="scheda.php?id=<?= $key ?>"><?= $persona['nome'] . ' ' . $persona['cognome'] ?></a></li>
        <?php endforeach; ?>
    </ul>
</main>