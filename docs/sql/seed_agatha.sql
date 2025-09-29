USE biblioteca_agatha;

INSERT IGNORE INTO genere(nome) VALUES
('Narrativa storica'),
('Sviluppo software'),
('Algoritmi'),
('Realismo magico');

INSERT INTO libro
  (titolo, autore, isbn, data_pubblicazione, editoriale, edizione, lingua, descrizione, cover_url, genere_id)
VALUES
-- Narrativa storica (1)
('I promessi sposi', 'Alessandro Manzoni', '9788807900257', '1842-01-01', 'Treves', 1, 'it', 'Romanzo storico italiano.', 'https://covers.openlibrary.org/b/isbn/9788807900257-L.jpg', 1),
('Il nome della rosa', 'Umberto Eco', '9788845292613', '1980-01-01', 'Bompiani', 1, 'it', 'Giallo storico ambientato in un monastero.', 'https://covers.openlibrary.org/b/isbn/9788845292613-L.jpg', 1),
('War and Peace', 'Leo Tolstoy', '9780140447934', '1869-01-01', 'Penguin', 1, 'en', 'Clásico de la narrativa histórica rusa.', 'https://covers.openlibrary.org/b/isbn/9780140447934-L.jpg', 1),
('The Pillars of the Earth', 'Ken Follett', '9780451166890', '1989-01-01', 'New American Library', 1, 'en', 'Catedral, intrigas y Edad Media.', '', 1), -- sin cover para probar fallback
('I Malavoglia', 'Giovanni Verga', '9788807902459', '1881-01-01', 'Einaudi', 1, 'it', 'Clásico del verismo italiano.', 'https://covers.openlibrary.org/b/isbn/9788807902459-L.jpg', 1);


INSERT INTO libro
  (titolo, autore, isbn, data_pubblicazione, editoriale, edizione, lingua, descrizione, cover_url, genere_id)
VALUES
-- Sviluppo software (2)
('Clean Code', 'Robert C. Martin', '9780132350884', '2008-08-01', 'Prentice Hall', 1, 'en', 'Principios y buenas prácticas.', 'https://covers.openlibrary.org/b/isbn/9780132350884-L.jpg', 2),
('Effective Java', 'Joshua Bloch', '9780134685991', '2018-01-06', 'Addison-Wesley', 3, 'en', 'Mejores prácticas en Java.', 'https://covers.openlibrary.org/b/isbn/9780134685991-L.jpg', 2),
('Design Patterns', 'Erich Gamma et al.', '9780201633610', '1994-10-21', 'Addison-Wesley', 1, 'en', 'Patrones de diseño GoF.', 'https://covers.openlibrary.org/b/isbn/9780201633610-L.jpg', 2),
('Refactoring', 'Martin Fowler', '9780134757599', '2018-11-19', 'Addison-Wesley', 2, 'en', 'Mejorar el diseño del código existente.', 'https://covers.openlibrary.org/b/isbn/9780134757599-L.jpg', 2);
