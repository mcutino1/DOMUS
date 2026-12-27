\set ON_ERROR_STOP on
-- Eseguire come postgres. Crea www solo se il ruolo manca.
SELECT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'www') AS ruolo_presente \gset
\if :ruolo_presente
\else
CREATE USER www WITH PASSWORD 'www';
\endif
CREATE DATABASE "DOMUS" OWNER www;
\connect "DOMUS"
SET ROLE www;

CREATE TABLE utenti (
    id serial PRIMARY KEY,
    nome varchar(50) NOT NULL,
    cognome varchar(50) NOT NULL,
    email varchar(100) NOT NULL UNIQUE,
    password_hash varchar(255) NOT NULL,
    ruolo varchar(20) NOT NULL DEFAULT 'viaggiatore'
);

CREATE TABLE alloggi (
    id serial PRIMARY KEY,
    proprietario_id integer REFERENCES utenti(id) ON DELETE CASCADE,
    titolo varchar(100) NOT NULL,
    descrizione text,
    citta varchar(50) NOT NULL,
    indirizzo varchar(150) NOT NULL,
    prezzo_notte numeric(10,2) NOT NULL,
    capienza_max integer NOT NULL
);

CREATE TABLE prenotazioni (
    id serial PRIMARY KEY,
    utente_id integer NOT NULL REFERENCES utenti(id) ON DELETE CASCADE,
    alloggio_id integer NOT NULL REFERENCES alloggi(id) ON DELETE CASCADE,
    data_inizio date NOT NULL,
    data_fine date NOT NULL,
    prezzo_totale numeric(10,2) NOT NULL,
    stato varchar(20) NOT NULL DEFAULT 'in_attesa',
    CHECK (data_inizio < data_fine)
);

CREATE TABLE recensioni (
    id serial PRIMARY KEY,
    utente_id integer NOT NULL REFERENCES utenti(id),
    voto smallint NOT NULL CHECK (voto BETWEEN 1 AND 5),
    commento varchar(1000) NOT NULL CHECK (btrim(commento) <> ''),
    creata_il timestamp with time zone NOT NULL DEFAULT now(),
    visibile boolean NOT NULL DEFAULT true
);

CREATE TABLE notizie (
    id serial PRIMARY KEY,
    autore_id integer NOT NULL REFERENCES utenti(id),
    titolo varchar(100) NOT NULL CHECK (btrim(titolo) <> ''),
    testo varchar(1000) NOT NULL CHECK (btrim(testo) <> ''),
    pubblicata_il timestamp with time zone NOT NULL DEFAULT now(),
    visibile boolean NOT NULL DEFAULT true
);
