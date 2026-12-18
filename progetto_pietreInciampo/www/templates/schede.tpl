<?php
/** @var $titolo Titolo della pagina (passato da schede.php) */
/** @var $persone Elenco delle persone (passato da schede.php) */
?>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= $this->e($titolo ?? 'Pietre d\'inciampo') ?></title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header class="site-header">
    <p class="site-header__brand">Pietre d'inciampo · Brescia</p>
</header>

<main class="container">
    <section class="hero">
        <h1><?= $this->e($titolo) ?></h1>
        <p class="hero__text">
            Questo progetto è stato realizzato per la giornata della posa di una pietra
            d'inciampo a Brescia prevista nel gennaio 2027.
        </p>
        <p class="hero__text">
            Lo scopo del progetto è quello di creare un sito online in cui si elencano
            le varie pietre d'inciampo depositate nelle zone di Brescia.
        </p>
        <p class="hero__text">
            Per ogni deportato si carica una pagina personale in cui sono inserite le
            seguenti informazioni: nome del deportato, foto della pietra d'inciampo,
            descrizione del deportato e alcune fotografie dell'abitazione in cui ha
            vissuto prima della deportazione. Alla fine di ogni pagina è stato creato
            un bottone per poter reindirizzare alla pagina principale.
        </p>
    </section>

    <section aria-label="Elenco dei deportati">
        <ul class="people-grid">
            <?php foreach ($persone as $key => $persona): ?>
            <li>
                <article class="person-card">
                    <a class="person-card__link" href="scheda.php?id=<?= (int) $key ?>">
                        <img class="person-card__img"
                             src="img/<?= $this->e($persona['immagine_pietra']) ?>"
                             alt="<?= $this->e($persona['descrizione_immagine_pietra']) ?>"
                             loading="lazy" decoding="async">
                        <div class="person-card__body">
                            <h2><?= $this->e($persona['nome'] . ' ' . $persona['cognome']) ?></h2>
                            <p class="person-card__meta">
                                Nato nel <?= $this->e($persona['anno_nascita']) ?>
                                · <?= $this->e($persona['locazione_campo']) ?>
                            </p>
                            <span class="person-card__cta">Vedi la scheda →</span>
                        </div>
                    </a>
                </article>
            </li>
            <?php endforeach; ?>
        </ul>
    </section>
</main>

<footer class="site-footer">
    In memoria delle vittime bresciane della deportazione.
</footer>

</body>
</html>
