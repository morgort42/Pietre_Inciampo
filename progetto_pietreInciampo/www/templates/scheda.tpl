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
    <div>
        <p>Il signor <?= $persona['cognome'].' '.$persona['nome'] ?> nato nel <?= $persona['anno_nascita'] ?> svolgeva la professione di <?= $persona['professione'] ?> e viene deportato a <?= $persona['locazione_campo'] . if($persona['data_deportazione'].lenght<=4){ echo'nel '}else{ echo'il '} . $persona['data_deportazione'] ?> dove morirà il <?= $persona['data_assassinio'] ?>.</p>
    </div>
    <form action="schede.php">
        <button type="submit">Torna alla home</button>
    </form>
</main>