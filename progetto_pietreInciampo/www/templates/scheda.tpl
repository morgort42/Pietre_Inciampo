<?php
/** @var $titolo...*/
?>

<title><?= $this->e($titolo ?? 'Deportati Bresciani') ?></title>

<main>
    <h1>Pagina Personale di <?= $persona['nome'] . ' ' . $persona['cognome'] ?></h1>
    <div>
        <img src="img/<?= $persona['immagine_pietra'] ?>" alt="<?= $persona['descrizione_immagine_pietra'] ?>" height="300">
        <img src="img/<?= $persona['immagine_frontale'] ?>" alt="<?= $persona['descrizione_immagine_frontale'] ?>" height="300">
        <img src="img/<?= $persona['immagine_cielo'] ?>" alt="<?= $persona['descrizione_immagine_cielo'] ?>" height="300">
    </div>
    <form action="schede.php">
        <button type="submit">Torna alla home</button>
    </form>
</main>