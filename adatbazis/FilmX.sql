CREATE DATABASE FilmX
DEFAULT CHARACTER SET utf8
COLLATE utf8_hungarian_ci;
USE FilmX;

CREATE TABLE felhasznalo (
  felhasznalo_id INT AUTO_INCREMENT PRIMARY KEY,
  felhasznalonev VARCHAR(50) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  jelszo_hash VARCHAR(255) NOT NULL,
  bemutatkozas TEXT,
  csatlakozas_datuma DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE film (
  film_id INT AUTO_INCREMENT PRIMARY KEY,
  cim VARCHAR(200) NOT NULL,
  eredeti_cim VARCHAR(200),
  megjelenesi_ev SMALLINT,
  hossz_perc SMALLINT,
  leiras TEXT
);

CREATE TABLE mufaj (
  mufaj_id INT AUTO_INCREMENT PRIMARY KEY,
  nev VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE film_mufaj (
  film_id INT NOT NULL,
  mufaj_id INT NOT NULL,
  PRIMARY KEY (film_id, mufaj_id),
  FOREIGN KEY (film_id) REFERENCES film (film_id),
  FOREIGN KEY (mufaj_id) REFERENCES mufaj (mufaj_id)
);

CREATE TABLE ertekeles (
  ertekeles_id INT AUTO_INCREMENT PRIMARY KEY,
  felhasznalo_id INT NOT NULL,
  film_id INT NOT NULL,
  pontszam TINYINT NOT NULL,
  datum DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (felhasznalo_id, film_id),
  FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalo (felhasznalo_id),
  FOREIGN KEY (film_id) REFERENCES film (film_id)
);

CREATE TABLE kritika (
  kritika_id INT AUTO_INCREMENT PRIMARY KEY,
  felhasznalo_id INT NOT NULL,
  film_id INT NOT NULL,
  szoveg TEXT NOT NULL,
  letrehozas_datuma DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalo (felhasznalo_id),
  FOREIGN KEY (film_id) REFERENCES film (film_id)
);

CREATE TABLE komment (
  komment_id INT AUTO_INCREMENT PRIMARY KEY,
  kritika_id INT NOT NULL,
  felhasznalo_id INT NOT NULL,
  szoveg TEXT NOT NULL,
  datum DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (kritika_id) REFERENCES kritika (kritika_id),
  FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalo (felhasznalo_id)
);

CREATE TABLE lista (
  lista_id INT AUTO_INCREMENT PRIMARY KEY,
  felhasznalo_id INT NOT NULL,
  nev VARCHAR(120) NOT NULL,
  leiras TEXT,
  letrehozas_datuma DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalo (felhasznalo_id)
);

CREATE TABLE lista_film (
  lista_id INT NOT NULL,
  film_id INT NOT NULL,
  hozzaadas_datuma DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (lista_id, film_id),
  FOREIGN KEY (lista_id) REFERENCES lista (lista_id),
  FOREIGN KEY (film_id) REFERENCES film (film_id)
);

CREATE TABLE naplobejegyzes (
  naplo_id INT AUTO_INCREMENT PRIMARY KEY,
  felhasznalo_id INT NOT NULL,
  film_id INT NOT NULL,
  megtekintes_datuma DATE NOT NULL,
  ujranezes BOOLEAN NOT NULL DEFAULT FALSE,
  FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalo (felhasznalo_id),
  FOREIGN KEY (film_id) REFERENCES film (film_id)
);

CREATE TABLE kovetes (
  koveto_id INT NOT NULL,
  kovetett_id INT NOT NULL,
  datum DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (koveto_id, kovetett_id),
  FOREIGN KEY (koveto_id) REFERENCES felhasznalo (felhasznalo_id),
  FOREIGN KEY (kovetett_id) REFERENCES felhasznalo (felhasznalo_id)
);

CREATE TABLE rendezo (
  rendezo_id INT AUTO_INCREMENT PRIMARY KEY,
  nev VARCHAR(150) NOT NULL,
  szuletesi_datum DATE
);

CREATE TABLE film_rendezo (
  film_id INT NOT NULL,
  rendezo_id INT NOT NULL,
  PRIMARY KEY (film_id, rendezo_id),
  FOREIGN KEY (film_id) REFERENCES film (film_id),
  FOREIGN KEY (rendezo_id) REFERENCES rendezo (rendezo_id)
);

CREATE TABLE szinesz (
  szinesz_id INT AUTO_INCREMENT PRIMARY KEY,
  nev VARCHAR(150) NOT NULL,
  szuletesi_datum DATE
);

CREATE TABLE film_szinesz (
  film_id INT NOT NULL,
  szinesz_id INT NOT NULL,
  PRIMARY KEY (film_id, szinesz_id),
  FOREIGN KEY (film_id) REFERENCES film (film_id),
  FOREIGN KEY (szinesz_id) REFERENCES szinesz (szinesz_id)
);


-- MINTA ADATOK: minden tablaba 15 rekord
-- Tesztadatok, a jelszo_hash ertekek nem valodi jelszo-hashek.

INSERT INTO felhasznalo (felhasznalo_id, felhasznalonev, email, jelszo_hash, bemutatkozas) VALUES
(1, 'filmrajongo1', 'filmrajongo1@example.com', 'teszt_hash_1', 'Szeretem a filmeket, ez a 1. tesztprofil.'),
(2, 'filmrajongo2', 'filmrajongo2@example.com', 'teszt_hash_2', 'Szeretem a filmeket, ez a 2. tesztprofil.'),
(3, 'filmrajongo3', 'filmrajongo3@example.com', 'teszt_hash_3', 'Szeretem a filmeket, ez a 3. tesztprofil.'),
(4, 'filmrajongo4', 'filmrajongo4@example.com', 'teszt_hash_4', 'Szeretem a filmeket, ez a 4. tesztprofil.'),
(5, 'filmrajongo5', 'filmrajongo5@example.com', 'teszt_hash_5', 'Szeretem a filmeket, ez a 5. tesztprofil.'),
(6, 'filmrajongo6', 'filmrajongo6@example.com', 'teszt_hash_6', 'Szeretem a filmeket, ez a 6. tesztprofil.'),
(7, 'filmrajongo7', 'filmrajongo7@example.com', 'teszt_hash_7', 'Szeretem a filmeket, ez a 7. tesztprofil.'),
(8, 'filmrajongo8', 'filmrajongo8@example.com', 'teszt_hash_8', 'Szeretem a filmeket, ez a 8. tesztprofil.'),
(9, 'filmrajongo9', 'filmrajongo9@example.com', 'teszt_hash_9', 'Szeretem a filmeket, ez a 9. tesztprofil.'),
(10, 'filmrajongo10', 'filmrajongo10@example.com', 'teszt_hash_10', 'Szeretem a filmeket, ez a 10. tesztprofil.'),
(11, 'filmrajongo11', 'filmrajongo11@example.com', 'teszt_hash_11', 'Szeretem a filmeket, ez a 11. tesztprofil.'),
(12, 'filmrajongo12', 'filmrajongo12@example.com', 'teszt_hash_12', 'Szeretem a filmeket, ez a 12. tesztprofil.'),
(13, 'filmrajongo13', 'filmrajongo13@example.com', 'teszt_hash_13', 'Szeretem a filmeket, ez a 13. tesztprofil.'),
(14, 'filmrajongo14', 'filmrajongo14@example.com', 'teszt_hash_14', 'Szeretem a filmeket, ez a 14. tesztprofil.'),
(15, 'filmrajongo15', 'filmrajongo15@example.com', 'teszt_hash_15', 'Szeretem a filmeket, ez a 15. tesztprofil.');

INSERT INTO film (film_id, cim, eredeti_cim, megjelenesi_ev, hossz_perc, leiras) VALUES
(1, 'Eredet', 'Inception', 2010, 148, 'Eredet rövid tesztleírása.'),
(2, 'Csillagok között', 'Interstellar', 2014, 169, 'Csillagok között rövid tesztleírása.'),
(3, 'Titanic', 'Titanic', 1997, 194, 'Titanic rövid tesztleírása.'),
(4, 'A sötét lovag', 'The Dark Knight', 2008, 152, 'A sötét lovag rövid tesztleírása.'),
(5, 'Mátrix', 'The Matrix', 1999, 136, 'Mátrix rövid tesztleírása.'),
(6, 'Avatar', 'Avatar', 2009, 162, 'Avatar rövid tesztleírása.'),
(7, 'Gladiátor', 'Gladiator', 2000, 155, 'Gladiátor rövid tesztleírása.'),
(8, 'Forrest Gump', 'Forrest Gump', 1994, 142, 'Forrest Gump rövid tesztleírása.'),
(9, 'Jurassic Park', 'Jurassic Park', 1993, 127, 'Jurassic Park rövid tesztleírása.'),
(10, 'A Gyűrűk Ura: A Gyűrű Szövetsége', 'The Lord of the Rings: The Fellowship of the Ring', 2001, 178, 'A Gyűrűk Ura: A Gyűrű Szövetsége rövid tesztleírása.'),
(11, 'Shrek', 'Shrek', 2001, 90, 'Shrek rövid tesztleírása.'),
(12, 'Toy Story', 'Toy Story', 1995, 81, 'Toy Story rövid tesztleírása.'),
(13, 'Vissza a jövőbe', 'Back to the Future', 1985, 116, 'Vissza a jövőbe rövid tesztleírása.'),
(14, 'A keresztapa', 'The Godfather', 1972, 175, 'A keresztapa rövid tesztleírása.'),
(15, 'Pókember: Irány a Pókverzum!', 'Spider-Man: Into the Spider-Verse', 2018, 117, 'Pókember: Irány a Pókverzum! rövid tesztleírása.');

INSERT INTO mufaj (mufaj_id, nev) VALUES
(1, 'Sci-fi'),
(2, 'Akció'),
(3, 'Dráma'),
(4, 'Romantikus'),
(5, 'Kaland'),
(6, 'Fantasy'),
(7, 'Vígjáték'),
(8, 'Animáció'),
(9, 'Krimi'),
(10, 'Thriller'),
(11, 'Horror'),
(12, 'Családi'),
(13, 'Misztikus'),
(14, 'Életrajzi'),
(15, 'Háborús');

INSERT INTO film_mufaj (film_id, mufaj_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15);

INSERT INTO ertekeles (felhasznalo_id, film_id, pontszam) VALUES
(1, 1, 2),
(2, 2, 3),
(3, 3, 4),
(4, 4, 5),
(5, 5, 6),
(6, 6, 7),
(7, 7, 8),
(8, 8, 9),
(9, 9, 10),
(10, 10, 1),
(11, 11, 2),
(12, 12, 3),
(13, 13, 4),
(14, 14, 5),
(15, 15, 6);

INSERT INTO kritika (kritika_id, felhasznalo_id, film_id, szoveg) VALUES
(1, 1, 1, 'A(z) Eredet szerintem érdekes film.'),
(2, 2, 2, 'A(z) Csillagok között szerintem érdekes film.'),
(3, 3, 3, 'A(z) Titanic szerintem érdekes film.'),
(4, 4, 4, 'A(z) A sötét lovag szerintem érdekes film.'),
(5, 5, 5, 'A(z) Mátrix szerintem érdekes film.'),
(6, 6, 6, 'A(z) Avatar szerintem érdekes film.'),
(7, 7, 7, 'A(z) Gladiátor szerintem érdekes film.'),
(8, 8, 8, 'A(z) Forrest Gump szerintem érdekes film.'),
(9, 9, 9, 'A(z) Jurassic Park szerintem érdekes film.'),
(10, 10, 10, 'A(z) A Gyűrűk Ura: A Gyűrű Szövetsége szerintem érdekes film.'),
(11, 11, 11, 'A(z) Shrek szerintem érdekes film.'),
(12, 12, 12, 'A(z) Toy Story szerintem érdekes film.'),
(13, 13, 13, 'A(z) Vissza a jövőbe szerintem érdekes film.'),
(14, 14, 14, 'A(z) A keresztapa szerintem érdekes film.'),
(15, 15, 15, 'A(z) Pókember: Irány a Pókverzum! szerintem érdekes film.');

INSERT INTO komment (kritika_id, felhasznalo_id, szoveg) VALUES
(1, 2, 'Egyetértek a(z) 1. kritikával.'),
(2, 3, 'Egyetértek a(z) 2. kritikával.'),
(3, 4, 'Egyetértek a(z) 3. kritikával.'),
(4, 5, 'Egyetértek a(z) 4. kritikával.'),
(5, 6, 'Egyetértek a(z) 5. kritikával.'),
(6, 7, 'Egyetértek a(z) 6. kritikával.'),
(7, 8, 'Egyetértek a(z) 7. kritikával.'),
(8, 9, 'Egyetértek a(z) 8. kritikával.'),
(9, 10, 'Egyetértek a(z) 9. kritikával.'),
(10, 11, 'Egyetértek a(z) 10. kritikával.'),
(11, 12, 'Egyetértek a(z) 11. kritikával.'),
(12, 13, 'Egyetértek a(z) 12. kritikával.'),
(13, 14, 'Egyetértek a(z) 13. kritikával.'),
(14, 15, 'Egyetértek a(z) 14. kritikával.'),
(15, 1, 'Egyetértek a(z) 15. kritikával.');

INSERT INTO lista (lista_id, felhasznalo_id, nev, leiras) VALUES
(1, 1, 'Filmlistám 1', 'A(z) 1. felhasználó tesztlistája.'),
(2, 2, 'Filmlistám 2', 'A(z) 2. felhasználó tesztlistája.'),
(3, 3, 'Filmlistám 3', 'A(z) 3. felhasználó tesztlistája.'),
(4, 4, 'Filmlistám 4', 'A(z) 4. felhasználó tesztlistája.'),
(5, 5, 'Filmlistám 5', 'A(z) 5. felhasználó tesztlistája.'),
(6, 6, 'Filmlistám 6', 'A(z) 6. felhasználó tesztlistája.'),
(7, 7, 'Filmlistám 7', 'A(z) 7. felhasználó tesztlistája.'),
(8, 8, 'Filmlistám 8', 'A(z) 8. felhasználó tesztlistája.'),
(9, 9, 'Filmlistám 9', 'A(z) 9. felhasználó tesztlistája.'),
(10, 10, 'Filmlistám 10', 'A(z) 10. felhasználó tesztlistája.'),
(11, 11, 'Filmlistám 11', 'A(z) 11. felhasználó tesztlistája.'),
(12, 12, 'Filmlistám 12', 'A(z) 12. felhasználó tesztlistája.'),
(13, 13, 'Filmlistám 13', 'A(z) 13. felhasználó tesztlistája.'),
(14, 14, 'Filmlistám 14', 'A(z) 14. felhasználó tesztlistája.'),
(15, 15, 'Filmlistám 15', 'A(z) 15. felhasználó tesztlistája.');

INSERT INTO lista_film (lista_id, film_id) VALUES
(1, 4),
(2, 5),
(3, 6),
(4, 7),
(5, 8),
(6, 9),
(7, 10),
(8, 11),
(9, 12),
(10, 13),
(11, 14),
(12, 15),
(13, 1),
(14, 2),
(15, 3);

INSERT INTO naplobejegyzes (felhasznalo_id, film_id, megtekintes_datuma, ujranezes) VALUES
(1, 1, '2026-11-01', 1),
(2, 2, '2026-11-02', 0),
(3, 3, '2026-11-03', 1),
(4, 4, '2026-11-04', 0),
(5, 5, '2026-11-05', 1),
(6, 6, '2026-11-06', 0),
(7, 7, '2026-11-07', 1),
(8, 8, '2026-11-08', 0),
(9, 9, '2026-11-09', 1),
(10, 10, '2026-11-10', 0),
(11, 11, '2026-11-11', 1),
(12, 12, '2026-11-12', 0),
(13, 13, '2026-11-13', 1),
(14, 14, '2026-11-14', 0),
(15, 15, '2026-11-15', 1);

INSERT INTO kovetes (koveto_id, kovetett_id) VALUES
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 6),
(6, 7),
(7, 8),
(8, 9),
(9, 10),
(10, 11),
(11, 12),
(12, 13),
(13, 14),
(14, 15),
(15, 1);

INSERT INTO rendezo (rendezo_id, nev) VALUES
(1, 'Christopher Nolan'),
(2, 'James Cameron'),
(3, 'Steven Spielberg'),
(4, 'Robert Zemeckis'),
(5, 'Ridley Scott'),
(6, 'Peter Jackson'),
(7, 'Francis Ford Coppola'),
(8, 'Sam Raimi'),
(9, 'Greta Gerwig'),
(10, 'Denis Villeneuve'),
(11, 'Quentin Tarantino'),
(12, 'Martin Scorsese'),
(13, 'David Fincher'),
(14, 'Guillermo del Toro'),
(15, 'Wes Anderson');

INSERT INTO film_rendezo (film_id, rendezo_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15);

INSERT INTO szinesz (szinesz_id, nev) VALUES
(1, 'Leonardo DiCaprio'),
(2, 'Matthew McConaughey'),
(3, 'Kate Winslet'),
(4, 'Christian Bale'),
(5, 'Keanu Reeves'),
(6, 'Zoe Saldana'),
(7, 'Russell Crowe'),
(8, 'Tom Hanks'),
(9, 'Sam Neill'),
(10, 'Elijah Wood'),
(11, 'Mike Myers'),
(12, 'Tom Hanks (szinkron)'),
(13, 'Michael J. Fox'),
(14, 'Al Pacino'),
(15, 'Shameik Moore');

INSERT INTO film_szinesz (film_id, szinesz_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15);
