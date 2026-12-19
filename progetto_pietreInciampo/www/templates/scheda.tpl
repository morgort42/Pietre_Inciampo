<?php
/** @var $titolo Titolo della pagina (passato da scheda.php) */
/** @var $persona Dati della persona (passati da scheda.php) */
?>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= $this->e(($persona['nome'] ?? '') . ' ' . ($persona['cognome'] ?? '') . ' — ' . ($titolo ?? 'Deportati Bresciani')) ?></title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header class="site-header">
    <p class="site-header__back"><a href="schede.php">← Torna all'elenco</a></p>
</header>

<main class="container">
    <article class="person">
        <p class="eyebrow">Pietra d'inciampo</p>
        <h1>Pagina Personale di <?= $this->e($persona['nome'] . ' ' . $persona['cognome']) ?></h1>

        <!-- Foto assegnata: la pietra d'inciampo (quadrata, protagonista) -->
        <figure class="plaque">
            <img src="img/<?= $this->e($persona['immagine_pietra']) ?>"
                 alt="<?= $this->e($persona['descrizione_immagine_pietra']) ?>"
                 decoding="async">
            <figcaption><?= $this->e($persona['descrizione_immagine_pietra']) ?></figcaption>
        </figure>

        <p class="bio">Il signor <?= $this->e($persona['cognome'] . ' ' . $persona['nome']) ?> nato nel <?= $this->e($persona['anno_nascita']) ?> svolgeva la professione di <?= $this->e($persona['professione']) ?> e venne deportato a <?= $this->e($persona['locazione_campo']) ?> <?= strlen($persona['data_deportazione']) <= 4 ? 'nel ' : 'il ' ?><?= $this->e($persona['data_deportazione']) ?> dove morì il <?= $this->e($persona['data_assassinio']) ?>.</p>

        <!-- Foto assegnate: abitazione frontale e vista dal basso verso il cielo -->
        <section aria-label="L'abitazione">
            <h2>La casa</h2>
            <p class="section-intro">Nelle seguenti fotografie sono presenti la casa del deportato e il cielo visibile dal balcone della sua abitazione</p>
            <div class="house-gallery">
                <figure>
                    <img src="img/<?= $this->e($persona['immagine_frontale']) ?>"
                         alt="<?= $this->e($persona['descrizione_immagine_frontale']) ?>"
                         loading="lazy" decoding="async">
                    <figcaption><?= $this->e($persona['descrizione_immagine_frontale']) ?></figcaption>
                </figure>
                <figure>
                    <img src="img/<?= $this->e($persona['immagine_cielo']) ?>"
                         alt="<?= $this->e($persona['descrizione_immagine_cielo']) ?>"
                         loading="lazy" decoding="async">
                    <figcaption><?= $this->e($persona['descrizione_immagine_cielo']) ?></figcaption>
                </figure>
            </div>
        </section>

        <!-- Foto del campo, gia' presente nel repository -->
        <section class="camp" aria-label="Il campo di deportazione">
            <h2>Il campo: <?= $this->e($persona['locazione_campo']) ?></h2>
            <figure>
                <img src="img/<?= $this->e($persona['immagine_campo']) ?>"
                     alt="<?= $this->e($persona['locazione_campo']) ?>"
                     loading="lazy" decoding="async">
                <figcaption><?= $this->e($persona['locazione_campo']) ?></figcaption>
            </figure>
        </section>

        <p class="back-wrap">
            <a class="button-back" href="schede.php">Torna alla home</a>
        </p>
    </article>
</main>

<footer class="site-footer">
    In memoria delle vittime bresciane della deportazione.
</footer>

</body>
</html>
