CREATE DATABASE IF NOT EXISTS biblioteca_agatha;

USE biblioteca_agatha;


CREATE TABLE genere(
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100)
);

ALTER TABLE genere
ADD UNIQUE KEY uk_genere_nome (nome);

INSERT IGNORE INTO genere(nome) VALUES
('Narrativa storica'),
('Sviluppo software'),
('Algoritmi'),
('Realismo magico');


CREATE TABLE libro(
	libro_id INT AUTO_INCREMENT PRIMARY KEY,
	titolo VARCHAR(200) NOT NULL,
	autore VARCHAR(150) NOT NULL,
	isbn VARCHAR(50) NOT NULL,
	data_pubblicazione DATE,
	editoriale VARCHAR(200),
	edizione INT,
	lingua VARCHAR(30),
	descrizione TEXT,
	cover_url TEXT,
	genere_id INT
);



-- relazioni table
ALTER TABLE libro
ADD CONSTRAINT fk_libro_genere
FOREIGN KEY (genere_id) REFERENCES 
genere(id);







