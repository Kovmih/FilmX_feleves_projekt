* **Készítő neve:** Földi Botond
* **Évfolyam / Szakma:** 13. évfolyam, Szoftverfejlesztő és -tesztelő technikus
* **Értékelő szaktanárok:** Bencze István és ifj. Bencze István
* **Dátum és verzió:** 2026. december 15. | Verzió: v1.0.0

# FilmX – Frontend terv

## 1. Mire való a frontend?

A frontend az a rész, amit a felhasználó lát és használ a böngészőben. A FilmX egy filmértékelő oldal, ahol a felhasználó:

* filmeket, rendezőket, színészeket és más tagokat kereshet;
* filmeket értékelhet 0,5 és 5 csillag között, fél csillagos lépésekkel;
* véleményt írhat egy filmről, és felveheti a megnézendő listájára;
* szerkesztheti a profilját (név, bemutatkozás, profilkép), és barátokat jelölhet.

A frontend egyoldalas alkalmazás (SPA): a lapok közötti váltáskor nem töltődik újra az egész oldal, csak a megváltozott rész frissül. Az adatokat a backendtől kéri le HTTP kérésekkel, a válasz JSON formátumú. A szabályokat (például hogy az értékelés 0,5 és 5 között legyen) a backend is ellenőrzi, a frontend ellenőrzése csak a gyorsabb visszajelzést szolgálja.

## 2. Használt technológiák és az indoklásuk

* **React.js:** a felületet kis, újrahasználható darabokra (komponensekre) bontja. Például a filmkártya ugyanaz a komponens a főoldalon, a keresésben és a profilon, nem kell háromszor megírni. Ha változik az adat, a React automatikusan újrarendereli (újrarajzolja) a felület érintett részét, és csak azt módosítja, ami tényleg megváltozott (virtuális DOM).
* **TypeScript:** a JavaScript típusokkal kiegészített változata. Előre leírjuk, milyen adatokat vár egy komponens vagy egy API-válasz, így az elírásokat a szerkesztő már írás közben jelzi, nem csak futtatáskor derülnek ki.
* **Vite:** a fejlesztői szerver és az építőeszköz, gyorsan indul, és a mentett változást azonnal megmutatja a böngészőben.
* **React Router:** a lapok közötti navigációt kezeli újratöltés nélkül (kliensoldali routing).

Azért SPA a választás, mert a FilmX sok interakciót tartalmaz (élő keresés, csillagozás), és a React frontendet a backendtől külön tarthatjuk. Így az API később más kliens (például mobilalkalmazás) számára is használható.

## 3. Hogyan kapcsolódik a backendhez?

A filmek adatait a backend kéri le a TMDB-től, így a TMDB API kulcs nem kerül a böngészőbe. A frontend három részre oszlik:

* **oldalak és komponensek:** ezek jelenítik meg az adatot, hálózati hívást nem indítanak;
* **állapotkezelés:** a hook-ok és a kontextus, ezek tartják nyilván, hogy mi töltődik, mi sikerült és mi hibás;
* **api modulok:** csak ezekben vannak a backendhez küldött kérések, így ha egy végpont megváltozik, egy helyen kell átírni.

## 4. Oldalak (útvonalak)

* `/` főoldal;
* `/kereses` keresés (filmek, rendezők, színészek, tagok);
* `/film/:id` egy film adatlapja;
* `/szemely/:id` egy színész vagy rendező adatlapja;
* `/belepes` és `/regisztracio`;
* `/profil`, `/megnezendo` és `/baratok`, ezekhez bejelentkezés kell.

A bejelentkezést igénylő oldalakat egy védő komponens (`VedettUtvonal`) ellenőrzi: ha a felhasználó nincs bejelentkezve, átirányítja a belépési oldalra. A keresés beállításait (aktív fül, szöveg, műfaj) az URL-ben tároljuk, így a keresés linkként megosztható, a böngésző vissza gombja pedig működik.

## 5. Állapotkezelés (adatok kezelése a kliensben)

Az állapot az az adat, amitől a felület megjelenése függ. Négy fajtáját különböztetjük meg:

* **Egy komponens saját adata** (például egy beírt szöveg, egy megnyitott ablak): `useState`.
* **Az URL-ben lévő adat** (film azonosítója, keresési szűrők): React Router.
* **Az egész alkalmazásban használt adat** (ki van bejelentkezve): `useContext`, az `AuthContext` kontextussal. Így nem kell a felhasználó adatát komponensről komponensre továbbadni.
* **A backendtől kapott adat** (filmek, értékelések, vélemények): `useEffect` és `useState`, egy saját `useAdat` hookban összefogva.

A backendtől érkező adat mindig három állapotban lehet: betöltés alatt, sikeresen megérkezett, vagy hibás. A felületen mindháromra van külön megjelenés. A `useEffect` akkor tölti újra az adatot, ha a figyelt érték (például a keresett szöveg) megváltozik. Ha közben újabb kérés indul, a régi válasz eldobódik, így nem írja felül az újabbat.

## 6. Komponensfa

App
└── Layout
    ├── Fejlec
    ├── Oldal (az aktuális útvonal szerint)
    │   ├── Fooldal ── Hero, FilmSor ── Poszter
    │   ├── Kereses ── FulSav, KeresoMezo, SzuroPanel,
    │   │               TalalatLista ── FilmKartya / SzemelyKartya / TagKartya
    │   ├── FilmOldal ── FilmReszletek ── Csillagok, ListaGomb
    │   │                SzereploLista, VelemenyUrlap, VelemenyLista
    │   ├── SzemelyOldal
    │   ├── Belepes / Regisztracio
    │   ├── Profil ── ProfilFejlec, BeallitasokUrlap, UtolsoErtekelesek
    │   ├── Megnezendo
    │   └── Baratok
    ├── Lablec
    └── Ertesites (átmeneti üzenetek)

A `Csillagok` komponens fél csillagot is tud: minden csillag két kattintható felből áll, a bal fele a fél, a jobb fele az egész értéket adja. Ugyanarra az értékre újra kattintva az értékelés törlődik.

## 7. Reszponzivitás

A felület mobilon is használható: 800 képpont szélesség alatt a kártyák egymás alá kerülnek, a menü tördelődik, a profil elemei egymás alá rendeződnek. Az interaktív elemek billentyűzettel is elérhetők, a képeknek van alternatív szövege, és az aktuális menüpont ki van emelve.

## 8. Jelenlegi állapot és a következő lépések

Elkészült egy egyszerűsített React és TypeScript prototípus: `Fejlec`, `FilmKartya`, `Csillagok` (fél csillaggal), `SzemelyKartya` és `TagKartya` komponensekkel, valamint főoldallal, kereséssel (film, rendező, színész, tag) és profil oldallal. A prototípus a TMDB-ből tölti az adatokat, és a lapváltást egyelőre egy állapotváltozó végzi.

A tavaszi félév fő lépései:

1. React Router bevezetése és az `api` modulok elkészítése;
2. a nyilvános oldalak (főoldal, keresés, film és személy adatlap) a backend végpontjaira kötve;
3. regisztráció, bejelentkezés és a védett oldalak;
4. értékelés, megnézendő lista, vélemények és a profilbeállítások;
5. barátkérések;
6. a visszajelzések (megerősítő ablak, értesítések) és a hibakezelés finomítása;
7. tesztelés és a mobilos megjelenés ellenőrzése.