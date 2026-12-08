# FilmX – Adatbázis tervezés és adatmodell

## Készítő neve
Kovács Mihály Péter

## Évfolyam / Szakma
13. évfolyam, Szoftverfejlesztő és -tesztelő technikus

## Értékelő szaktanárok
Bencze István és ifj. Bencze István

## Dátum és verzió
2026. december 15. | Verzió: v1.0.0

---

# Technológiaválasztás indoklása

A FilmX rendszer relációs adatbázisként MySQL adatbázis-kezelőt használ. A MySQL gyors, megbízható és széles körben alkalmazott adatbázis-kezelő rendszer, amely kiválóan alkalmas webes alkalmazások kiszolgálására.

A relációs adatbázis előnyei:

- biztosítja az adatok konzisztenciáját
- támogatja az ACID tulajdonságokat
- lehetővé teszi az idegen kulcsok használatát
- csökkenti az adatredundanciát
- gyors lekérdezéseket tesz lehetővé indexek segítségével

A FilmX rendszerben több egymással kapcsolatban álló adatot kell tárolni, például felhasználókat, filmeket, értékeléseket és műfajokat, ezért a relációs adatbázis megfelelő választás.

---

# Koncepcionális adatmodell

A rendszer fő entitásai:

- Felhasználó
- Film
- Műfaj
- Értékelés
- Megnézendő lista

A felhasználók regisztrálhatnak, bejelentkezhetnek, filmeket kereshetnek, értékelhetnek, valamint saját megnézendő listát hozhatnak létre.

Minden film egy műfajhoz tartozik.

Egy felhasználó több filmet is értékelhet.

Egy filmhez több értékelés is tartozhat.

A felhasználók tetszőleges számú filmet vehetnek fel a megnézendő listájukra.

---

# Entitások

## Users

A rendszer felhasználóit tárolja.

Mezők:

- id
- username
- email
- password
- profile_picture
- created_at

---

## Movies

A rendszerben szereplő filmek.

Mezők:

- id
- title
- description
- release_year
- duration
- poster
- genre_id

---

## Genres

A filmek műfajait tárolja.

Mezők:

- id
- name

---

## Reviews

A felhasználók értékelései.

Mezők:

- id
- user_id
- movie_id
- rating
- review_text
- created_at

---

## Watchlist

A felhasználók megnézendő filmjeit tárolja.

Mezők:

- id
- user_id
- movie_id
- added_at