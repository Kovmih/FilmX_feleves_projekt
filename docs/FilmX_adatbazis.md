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

# 1. Technológiaválasztás indoklása

A FilmX rendszer adatainak tárolására MySQL adatbázist használunk.

A MySQL egy relációs adatbázis-kezelő rendszer, amely alkalmas webalkalmazások adatainak tárolására.

Azért választottuk, mert az iskolában is ezt tanultuk, könnyen kezelhető, és jól használható Node.js backenddel.

Az adatbázist phpMyAdmin segítségével is tudjuk kezelni.

A relációs adatbázis előnyei:

- Az adatokat külön táblákban tárolhatjuk.
- Elsődleges és idegen kulcsokat használhatunk.
- Kapcsolatokat hozhatunk létre a táblák között.
- Csökkenthetjük a felesleges adatismétlést.
- SQL-lekérdezésekkel könnyen elérhetjük az adatokat.

A FilmX alkalmazásban felhasználók, filmek, értékelések, kritikák és egyéb adatok tárolására van szükség, ezért megfelelő választás a MySQL.

---

# 2. Koncepcionális adatmodell

A koncepcionális adatmodellben meghatározzuk, hogy milyen adatokat szeretnénk tárolni az alkalmazásban.

A rendszer fő entitásai:

- Felhasználó
- Film
- Műfaj
- Értékelés
- Kritika
- Komment
- Lista
- Naplóbejegyzés
- Követés
- Rendező
- Színész

A felhasználók regisztrálhatnak, bejelentkezhetnek, filmeket kereshetnek és értékelhetnek.

Egy felhasználó több filmhez is írhat kritikát, és más felhasználók kritikáihoz kommenteket fűzhet.

A filmeket műfajokhoz, rendezőkhöz és színészekhez kapcsoljuk.

Egy film több műfajhoz is tartozhat, ezért külön kapcsolótáblát használunk.

A felhasználók saját filmlistákat hozhatnak létre, valamint naplózhatják a megtekintett filmeket.

A rendszerben lehetőség van más felhasználók követésére is.

---

# 3. Entitások

Az adatbázis összesen 15 táblából áll.

## 3.1. felhasznalo

A rendszer felhasználóinak adatait tárolja.

Mezők:

- `felhasznalo_id` – A felhasználó egyedi azonosítója.
- `felhasznalonev` – A felhasználó neve.
- `email` – A felhasználó email-címe.
- `jelszo_hash` – A jelszó hash-elt változata.
- `bemutatkozas` – A felhasználó bemutatkozása.
- `csatlakozas_datuma` – A regisztráció időpontja.

Elsődleges kulcs: `felhasznalo_id`

## 3.2. film

A rendszerben szereplő filmek adatait tárolja.

Mezők:

- `film_id` – A film egyedi azonosítója.
- `cim` – A film címe.
- `eredeti_cim` – A film eredeti címe.
- `megjelenesi_ev` – A megjelenés éve.
- `hossz_perc` – A film hossza percben.
- `leiras` – A film rövid leírása.

Elsődleges kulcs: `film_id`

## 3.3. mufaj

A filmek műfajait tárolja.

Mezők:

- `mufaj_id` – A műfaj azonosítója.
- `nev` – A műfaj neve.

Elsődleges kulcs: `mufaj_id`

## 3.4. film_mufaj

A filmek és műfajok közötti kapcsolatot tárolja.

Mezők:

- `film_id`
- `mufaj_id`

A két mező együtt alkotja az elsődleges kulcsot.

Mindkét mező idegen kulcs is.

## 3.5. ertekeles

A felhasználók filmekhez adott pontszámait tárolja.

Mezők:

- `ertekeles_id` – Az értékelés azonosítója.
- `felhasznalo_id` – Az értékelést készítő felhasználó.
- `film_id` – Az értékelt film.
- `pontszam` – A film pontszáma.
- `datum` – Az értékelés dátuma.

Elsődleges kulcs: `ertekeles_id`

Idegen kulcsok: `felhasznalo_id`, `film_id`

Egy felhasználó egy filmet csak egyszer értékelhet.

## 3.6. kritika

A filmekhez írt szöveges véleményeket tárolja.

Mezők:

- `kritika_id`
- `felhasznalo_id`
- `film_id`
- `szoveg`
- `letrehozas_datuma`

Elsődleges kulcs: `kritika_id`

Idegen kulcsok: `felhasznalo_id`, `film_id`

## 3.7. komment

A kritikákhoz írt hozzászólásokat tárolja.

Mezők:

- `komment_id`
- `kritika_id`
- `felhasznalo_id`
- `szoveg`
- `datum`

Elsődleges kulcs: `komment_id`

Idegen kulcsok: `kritika_id`, `felhasznalo_id`

## 3.8. lista

A felhasználók által létrehozott filmlistákat tárolja.

Mezők:

- `lista_id`
- `felhasznalo_id`
- `nev`
- `leiras`
- `letrehozas_datuma`

Elsődleges kulcs: `lista_id`

Idegen kulcs: `felhasznalo_id`

## 3.9. lista_film

A listákhoz tartozó filmeket tárolja.

Mezők:

- `lista_id`
- `film_id`
- `hozzaadas_datuma`

Elsődleges kulcs: `lista_id`, `film_id`

Idegen kulcsok: `lista_id`, `film_id`

## 3.10. naplobejegyzes

A felhasználók által megtekintett filmeket tárolja.

Mezők:

- `naplo_id`
- `felhasznalo_id`
- `film_id`
- `megtekintes_datuma`
- `ujranezes`

Elsődleges kulcs: `naplo_id`

Idegen kulcsok: `felhasznalo_id`, `film_id`

Az `ujranezes` mező azt jelzi, hogy a felhasználó újranézte-e a filmet.

## 3.11. kovetes

A felhasználók közötti követéseket tárolja.

Mezők:

- `koveto_id`
- `kovetett_id`
- `datum`

Elsődleges kulcs: `koveto_id`, `kovetett_id`

Mindkét azonosító a `felhasznalo` táblára hivatkozik.

## 3.12. rendezo

A rendezők adatait tárolja.

Mezők:

- `rendezo_id`
- `nev`
- `szuletesi_datum`

Elsődleges kulcs: `rendezo_id`

## 3.13. film_rendezo

A filmek és rendezők közötti kapcsolatot tárolja.

Mezők:

- `film_id`
- `rendezo_id`

A két mező együtt alkotja az elsődleges kulcsot.

## 3.14. szinesz

A színészek adatait tárolja.

Mezők:

- `szinesz_id`
- `nev`
- `szuletesi_datum`

Elsődleges kulcs: `szinesz_id`

## 3.15. film_szinesz

A filmek és színészek kapcsolatát tárolja.

Mezők:

- `film_id`
- `szinesz_id`

A két mező együtt alkotja az elsődleges kulcsot.

---

# 4. Logikai adatmodell

A logikai adatmodellben meghatározzuk a táblák közötti kapcsolatokat.

Az adatbázisban 1:N és N:M kapcsolatokat használunk.

## 4.1. Egy a többhöz kapcsolat (1:N)

Egy felhasználó több értékelést is készíthet, de egy értékelés csak egy felhasználóhoz tartozhat.

Például:

`felhasznalo (1) → (N) ertekeles`

További 1:N kapcsolatok:

- Egy filmhez több értékelés tartozhat.
- Egy felhasználó több kritikát írhat.
- Egy kritikához több komment tartozhat.
- Egy felhasználó több listát készíthet.
- Egy felhasználónak több naplóbejegyzése lehet.

## 4.2. Több a többhöz kapcsolat (N:M)

Egy film több műfajhoz is tartozhat, és egy műfajhoz több film is tartozhat.

Ezért létrehoztuk a `film_mufaj` kapcsolótáblát.

További N:M kapcsolatok:

- Film és rendező: `film_rendezo`
- Film és színész: `film_szinesz`
- Lista és film: `lista_film`
- Felhasználó és felhasználó: `kovetes`

A kapcsolótáblákban idegen kulcsok segítségével kötjük össze a rekordokat.

---

# 5. ER-diagram

Az ER-diagram az adatbázis tábláit és azok kapcsolatait mutatja be.

A diagramon szerepelnek az elsődleges kulcsok (PK) és az idegen kulcsok (FK).

```mermaid
erDiagram
    felhasznalo {
        int felhasznalo_id PK
        varchar felhasznalonev
        varchar email
        varchar jelszo_hash
        text bemutatkozas
        datetime csatlakozas_datuma
    }

    film {
        int film_id PK
        varchar cim
        varchar eredeti_cim
        smallint megjelenesi_ev
        smallint hossz_perc
        text leiras
    }

    mufaj {
        int mufaj_id PK
        varchar nev
    }

    film_mufaj {
        int film_id PK,FK
        int mufaj_id PK,FK
    }

    ertekeles {
        int ertekeles_id PK
        int felhasznalo_id FK
        int film_id FK
        tinyint pontszam
        datetime datum
    }

    kritika {
        int kritika_id PK
        int felhasznalo_id FK
        int film_id FK
        text szoveg
        datetime letrehozas_datuma
    }

    komment {
        int komment_id PK
        int kritika_id FK
        int felhasznalo_id FK
        text szoveg
        datetime datum
    }

    lista {
        int lista_id PK
        int felhasznalo_id FK
        varchar nev
        text leiras
        datetime letrehozas_datuma
    }

    lista_film {
        int lista_id PK,FK
        int film_id PK,FK
        datetime hozzaadas_datuma
    }

    naplobejegyzes {
        int naplo_id PK
        int felhasznalo_id FK
        int film_id FK
        date megtekintes_datuma
        boolean ujranezes
    }

    kovetes {
        int koveto_id PK,FK
        int kovetett_id PK,FK
        datetime datum
    }

    rendezo {
        int rendezo_id PK
        varchar nev
        date szuletesi_datum
    }

    film_rendezo {
        int film_id PK,FK
        int rendezo_id PK,FK
    }

    szinesz {
        int szinesz_id PK
        varchar nev
        date szuletesi_datum
    }

    film_szinesz {
        int film_id PK,FK
        int szinesz_id PK,FK
    }

    felhasznalo ||--o{ ertekeles : keszit
    film ||--o{ ertekeles : kap

    felhasznalo ||--o{ kritika : ir
    film ||--o{ kritika : kap

    kritika ||--o{ komment : tartalmaz
    felhasznalo ||--o{ komment : ir

    felhasznalo ||--o{ lista : letrehoz
    lista ||--o{ lista_film : tartalmaz
    film ||--o{ lista_film : szerepel

    felhasznalo ||--o{ naplobejegyzes : rogzit
    film ||--o{ naplobejegyzes : szerepel

    film ||--o{ film_mufaj : tartozik
    mufaj ||--o{ film_mufaj : tartalmaz

    film ||--o{ film_rendezo : rendelkezik
    rendezo ||--o{ film_rendezo : rendez

    film ||--o{ film_szinesz : tartalmaz
    szinesz ||--o{ film_szinesz : szerepel

    felhasznalo ||--o{ kovetes : koveto
    felhasznalo ||--o{ kovetes : kovetett
```

---

# 6. Normalizáció

A normalizáció célja, hogy az adatbázisban ne tároljunk feleslegesen ismétlődő adatokat.

Az adatbázis tervezése során az első három normálformát vettük figyelembe.

## 6.1. Első normálforma (1NF)

Az első normálforma szerint egy mezőben csak egy értéket tárolunk.

Például egy film több műfajhoz is tartozhat.

A műfajokat nem egyetlen mezőben, vesszővel elválasztva tároljuk.

Helyette külön `mufaj` és `film_mufaj` táblát használunk.

Így minden mező egyetlen értéket tartalmaz.

## 6.2. Második normálforma (2NF)

A második normálforma szerint minden nem kulcs mezőnek a teljes elsődleges kulcstól kell függnie.

Például a `lista_film` táblában a `lista_id` és a `film_id` együtt alkotják az elsődleges kulcsot.

A `hozzaadas_datuma` azt mutatja meg, hogy egy adott film mikor került fel egy adott listára.

Ez az adat a két azonosító együtteséhez tartozik.

## 6.3. Harmadik normálforma (3NF)

A harmadik normálforma szerint a nem kulcs mezők nem függhetnek egymástól, csak az elsődleges kulcstól.

Például az `ertekeles` táblában nem tároljuk el a felhasználó nevét.

Csak a `felhasznalo_id` szerepel benne.

A felhasználó neve a `felhasznalo` táblában található.

Így ha a felhasználó megváltoztatja a nevét, azt csak egy helyen kell módosítani.

Az adatbázis tábláit úgy terveztük meg, hogy megfeleljenek az első három normálformának.

---

# 7. Fizikai adatmodell

A fizikai adatmodellben meghatározzuk a táblák mezőinek adattípusait és a kulcsokat.

Az adatbázis elkészítéséhez MySQL-t használunk.

A következő adattípusokat alkalmazzuk:

| Adattípus | Feladata |
|---|---|
| INT | Egész számok tárolása |
| SMALLINT | Kisebb egész számok tárolása |
| TINYINT | Kis egész számok tárolása |
| VARCHAR | Rövidebb szövegek tárolása |
| TEXT | Hosszabb szövegek tárolása |
| DATE | Dátum tárolása |
| DATETIME | Dátum és idő tárolása |
| BOOLEAN | Igaz vagy hamis érték tárolása |

## 7.1. Elsődleges kulcsok

Az elsődleges kulcs egyértelműen azonosítja a rekordokat.

Például:

```sql
film_id INT AUTO_INCREMENT PRIMARY KEY
```

Az `AUTO_INCREMENT` automatikusan növeli az azonosítót.

## 7.2. Idegen kulcsok

Az idegen kulcsok segítségével kapcsolatot hozunk létre a táblák között.

Például:

```sql
FOREIGN KEY (film_id) REFERENCES film (film_id)
```

Ez biztosítja, hogy az értékelés egy létező filmhez kapcsolódjon.

## 7.3. Egyedi értékek

A `UNIQUE` segítségével megakadályozhatjuk az ismétlődő értékeket.

Például a felhasználók email-címe nem lehet azonos.

```sql
email VARCHAR(255) NOT NULL UNIQUE
```

Az értékelés táblában a következő megkötést használjuk:

```sql
UNIQUE (felhasznalo_id, film_id)
```

Ez megakadályozza, hogy egy felhasználó ugyanahhoz a filmhez több értékelést hozzon létre.

---

# 8. Az adatbázis megvalósítása

Az adatbázis létrehozásához SQL-parancsokat használunk.

A teljes adatbázisséma a következő fájlban található:

`database/schema.sql`

Az SQL-fájl tartalmazza:

- A FilmX adatbázis létrehozását.
- A 15 tábla létrehozását.
- Az adattípusokat.
- Az elsődleges kulcsokat.
- Az idegen kulcsokat.
- Az egyedi értékekre vonatkozó megkötéseket.

Az adatbázist phpMyAdmin segítségével is létrehozhatjuk.

Az SQL-fájl importálása után megjelennek a táblák és azok kapcsolatai.

---

# 9. Összegzés

A FilmX projekt adatbázisának tervezése során meghatároztam az alkalmazáshoz szükséges táblákat és kapcsolatokat.

Az adatbázis összesen 15 táblából áll.

A táblák a felhasználók, filmek, értékelések, kritikák, kommentek, listák és egyéb adatok tárolására szolgálnak.

Az adatbázisban elsődleges és idegen kulcsokat használunk.

A tervezés során figyelembe vettem az első három normálformát, hogy elkerüljük a felesleges adatismétlést.

Az ER-diagram segítségével átláthatók a táblák és a közöttük lévő kapcsolatok.

Az elkészített adatbázis megfelelő alapot biztosít a FilmX webalkalmazás további fejlesztéséhez.