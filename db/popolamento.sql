\set ON_ERROR_STOP on
-- Eseguire una volta su un database appena creato.
BEGIN;

INSERT INTO utenti (nome, cognome, email, password_hash, ruolo) VALUES
    ('Martina', 'Demo', 'host@example.test', '$2a$12$k4.7yAUdlib0HpZ5hQOxGuDSDmOPi8MSdcGctLMEMdfNZV4xfUxQy', 'host'),
    ('Giulia', 'Demo', 'viaggiatore@example.test', '$2a$12$/dNc23VIfP0AbAsftI0JueofuhEmmPJYBi26m8m4hHKMJteBEuOYC', 'viaggiatore');

-- Nel database appena creato l'host ha ID 1 e il viaggiatore ID 2.
INSERT INTO alloggi (proprietario_id, titolo, descrizione, citta, indirizzo, prezzo_notte, capienza_max) VALUES
    (1, 'Casa Mamì Positano', 'Alloggio di prova per il progetto.', 'Positano', 'Indirizzo dimostrativo', 120.00, 4);

-- Le date sono relative al giorno in cui si esegue lo script.
INSERT INTO prenotazioni (utente_id, alloggio_id, data_inizio, data_fine, prezzo_totale, stato) VALUES
    (2, 1, current_date + 7, current_date + 10, 360.00, 'confermata'),
    (2, 1, current_date + 14, current_date + 16, 240.00, 'in_attesa'),
    (2, 1, current_date + 21, current_date + 23, 240.00, 'annullata');

INSERT INTO recensioni (utente_id, voto, commento, visibile) VALUES
    (2, 5, 'Una comoda base per esplorare Positano a piedi.', true),
    (2, 4, 'Recensione di prova per la moderazione.', false);

INSERT INTO notizie (autore_id, titolo, testo) VALUES
    (1, 'Aperte le prenotazioni', 'Consulta il calendario per verificare le date disponibili.');

COMMIT;
