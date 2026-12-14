- **Készítő neve:** [Hajas Levente]
- **Évfolyam / Szakma:** 13. évfolyam, Szoftverfejlesztő és -tesztelő technikus
- **Értékelő szaktanárok:** Bencze István és ifj. Bencze István
- **Dátum és verzió:** 2026. december 15. | Verzió: v1.0.0

# 3. Backend architektúra és REST API specifikáció – Filmex

## 3.1. Technológiai elemzés
A **Filmex** szerveroldali rétege **Node.js** futtatókörnyezetre, **Express.js** keretrendszerre és **mysql2** adatbázis-illesztőre épül:
* **Eseményhurok (Event Loop) és nem blokkoló I/O:** A Node.js aszinkron módon kezeli az adatbázis-lekérdezéseket és a HTTP kéréseket, így a szerver várakozás nélkül, egyszerre több felhasználót is gyorsan ki tud szolgálni.
**Middleware lánc:** Az Express.js köztesrétegei (például az `express.json()`, amely a beérkező JSON adatokat dolgozza fel, valamint a jogosultság-ellenőrző és hibakezelő függvények) lépésről lépésre ellenőrzik a kéréseket.
* **Közvetlen SQL kapcsolat (`mysql2`):** A szerver a `mysql2` csomag segítségével kapcsolódik a MySQL adatbázishoz, és SQL lekérdezésekkel (`db.query`) kezeli a táblák közötti összetett műveleteket.

---


## 3.2. Mappastruktúra és rétegzettség
A backend felelősségi körök szerint elkülönített rétegekre tagolódik:

```text
backend/
├── config/db.js             # MySQL kapcsolat (mysql2)
├── controllers/             # Üzleti logika és SQL lekérdezések (auth, film, ertekeles)
├── middlewares/             # JWT jogosultság-ellenőrzés és hibakezelés
├── routes/                  # REST útvonalak (/api/v1/...)
└── server.js                # Alkalmazás belépési pont, middleware-ek, port figyelés