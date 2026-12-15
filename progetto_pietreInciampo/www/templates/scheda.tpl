<?php
/** @var $titolo...*/
?>

<title><?= $this->e($titolo ?? 'Deportati Bresciani') ?></title>

<main>
    <h1>Pagina Personale di <?= $persona['nome'] . ' ' . $persona['cognome'] ?></h1>
    <div>
        <img src="img/<?= $persona['immagine_pietra'] ?>" alt="<?= $persona['descrizione_immagine_pietra'] ?>" height="300">
        <p>Il signor <?= $persona['cognome'].' '.$persona['nome'] ?> nato nel <?= $persona['anno_nascita'] ?> svolgeva la professione di <?= $persona['professione'] ?> e venne deportato a <?= $persona['locazione_campo'] ?> <?= strlen($persona['data_deportazione'])<=4 ? 'nel ' : 'il ' ?> <?= $persona['data_deportazione'] ?> dove morì il <?= $persona['data_assassinio'] ?>.</p>
        <img src="img/<?= $persona['immagine_frontale'] ?>" alt="<?= $persona['descrizione_immagine_frontale'] ?>" height="300">
        <img src="img/<?= $persona['immagine_cielo'] ?>" alt="<?= $persona['descrizione_immagine_cielo'] ?>" height="300">
        <p>Nelle seguenti fotografie sono presenti la casa del deportato e il cielo visibile dal balcone della sua abitazione</p>
    </div>
    <div>
        <img src="img/<?= $persona['immagine_campo'] ?>" alt="<?= $persona['descrizione_immagine_pietra'] ?>" height="300">
    </div>

    <form action="schede.php">
        <button type="submit">Torna alla home</button>
    </form>
</main>