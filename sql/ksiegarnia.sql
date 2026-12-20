-- Księgarnia: schemat i dane
CREATE TABLE ksiazki (id INTEGER PRIMARY KEY, tytul TEXT, autor TEXT, cena REAL);

INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Lalka', 'Bolesław Prus', 39.90);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Pan Tadeusz', 'Adam Mickiewicz', 29.90);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Quo vadis', 'Henryk Sienkiewicz', 34.50);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Ogniem i mieczem', 'Henryk Sienkiewicz', 42.00);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Solaris', 'Stanisław Lem', 32.90);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Golem XIV', 'Stanisław Lem', 27.50);
INSERT INTO ksiazki (tytul, autor, cena) VALUES ('Ferdydurke', 'Witold Gombrowicz', 31.00);

-- zapytanie 1: wszystkie książki od najtańszej
SELECT tytul, cena FROM ksiazki ORDER BY cena;

-- zapytanie 2: książki tańsze niż 35 zł
SELECT tytul FROM ksiazki WHERE cena < 35;

-- zapytanie 3: liczba książek
SELECT COUNT(*) FROM ksiazki;

-- zapytanie 4: średnia cena książek każdego autora, od najdroższej
SELECT autor, COUNT(*) AS liczba, ROUND(AVG(cena), 2) AS srednia_cena FROM ksiazki GROUP BY autor ORDER BY srednia_cena DESC;
