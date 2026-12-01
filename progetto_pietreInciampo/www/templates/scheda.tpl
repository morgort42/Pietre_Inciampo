<?php
/** @var $titolo...*/
?>

<title><?= $this->e($titolo ?? 'Deportati Bresciani') ?></title>

<main>
    <h1>Pagina Personale di <?= $persona['nome'] . ' ' . $persona['cognome'] ?></h1>
    <div>
        <img src="img/<?= $persona['immagine_pietra'] ?>" alt="<?= $persona['descrizione_immagine_pietra'] ?>">
    </div>
</main>