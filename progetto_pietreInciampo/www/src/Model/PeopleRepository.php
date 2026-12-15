<?php

namespace Model;

class PeopleRepository
{
    static function getPeople() : array
    {
        return [
            '1' => [
                'nome' => 'Giacomo',
                'cognome' => 'Mottinelli',
                'professione' => 'politico',
                'anno_nascita' => '1927',
                'data_deportazione' => '1944',
                'data_assassinio' => '4/5/1945',
                'locazione_campo' => 'Mauthausen Gusen',

                'immagine_cielo' => 'Giacomo_Mottinelli_cielo.jpg',
                'immagine_frontale' => 'Giacomo_Mottinelli_frontale.jpg',
                'immagine_pietra' => 'Giacomo_Mottinelli_pietra.jpg',
                'immagine_campo' => 'Mauthausen.jpg',
                'descrizione_immagine_cielo' => 'Immagine luogo abitazione dal basso',
                'descrizione_immagine_frontale' => 'Immagine luogo abitazione frontale',
                'descrizione_immagine_pietra' => 'Immagine della pietra d\'inciampo dedicata al deportato',

            ],
            '2' => [
                'nome' => 'Pierino Franco',
                'cognome' => 'Silli',
                'professione' => 'militare',
                'anno_nascita' => '1922',
                'data_deportazione' => '9/9/1943',
                'data_assassinio' => '19/4/1945',
                'locazione_campo' => 'Pelplin',

                'immagine_cielo' => 'Pierino_Franco_Silli_cielo.jpg',
                'immagine_frontale' => 'Pierino_Franco_Silli_frontale.jpg',
                'immagine_pietra' => 'Pierino_Franco_Silli_pietra.jpg',
                'immagine_campo' => 'Pelplin_Stutthof.jpg',
                'descrizione_immagine_cielo' => 'Immagine luogo abitazione dal basso',
                'descrizione_immagine_frontale' => 'Immagine luogo abitazione frontale',
                'descrizione_immagine_pietra' => 'Immagine della pietra d\'inciampo dedicata all\' internato militare',
            ],
        ];
    }
    static function getPeopleByID(int $id) : array
    {
        $persone = self::getPeople();
        return $persone[$id];
    }
}