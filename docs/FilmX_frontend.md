* **Készítő neve:** Földi Botond
* **Évfolyam / Szakma:** 13. évfolyam, Szoftverfejlesztő és -tesztelő technikus
* **Értékelő szaktanárok:** Bencze István és ifj. Bencze István
* **Dátum és verzió:** 2026. december 15. | Verzió: v1.0.0

# FilmX – Frontend architektúra és felhasználói felület

## 1. A frontend feladata

A FilmX frontend egy egyoldalas alkalmazás (SPA, Single Page Application), amely a felhasználó számára biztosítja a filmek, rendezők, színészek és regisztrált tagok keresését, a filmek fél csillagos (0,5 és 5,0 közötti, 0,5-ös lépésközű) értékelését, szöveges vélemények írását, a megnézendő lista kezelését, valamint a profil és a baráti kapcsolatok kezelését.

A kliens felelőssége a felhasználói felület deklaratív renderelése az alkalmazásállapot alapján, a felhasználói interakciók által kiváltott aszinkron HTTP kérések indítása a REST API felé, a JSON válaszok típusbiztos feldolgozása, a kliensoldali validáció és a hibaállapotok kommunikálása. A biztonsági szempontból lényeges szabályokat (jogosultság, értéktartományok) a backend is érvényesíti, a kliensoldali ellenőrzés kizárólag a felhasználói élményt szolgálja.

## 2. Technológiai elemzés

**React.js.** A felület önálló, újrahasználható komponensekből épül fel, így az ismétlődő elemek (például a filmkártya a főoldalon, a keresésben és a profilon) egyetlen implementációból származnak. A deklaratív renderelés miatt a fejlesztő a felület kívánt állapotát írja le, az állapotváltozás által kiváltott újrarenderelést a React végzi. A virtuális DOM egyeztetése (reconciliation) során csak a ténylegesen megváltozott DOM-csomópontok módosulnak, ami gyors értékelésnél és gépelés közbeni szűrésnél is gyors felületet ad. Az adatfolyam egyirányú: az adat `props` útján halad a szülőtől a gyermek felé, a változásról a gyermek visszahívási függvényen (callback) értesíti a szülőt. A hook-ok (`useState`, `useEffect`, `useContext`) a függvénykomponensekben is lehetővé teszik az állapot és a mellékhatások kezelését.

**TypeScript.** A statikus típusrendszer az API szerződését (kérés- és válaszstruktúrák) fordítási időben ellenőrzi, ezért az elgépelt mezőnevek vagy a hibás típusok már fejlesztés közben kiderülnek. A kötött értékkészletű állapotokat (például a keresési fülek) unió típusok modellezik, ami kizárja az érvénytelen állapotokat.

**Vite.** Gyors fejlesztői szervert és Hot Module Replacement funkciót biztosít, a produkciós build pedig optimalizált, kódfelosztott csomagokat állít elő. A környezeti változókat (például az API alap URL-jét) beépítve kezeli.

**React Router.** Kliensoldali routingot valósít meg a böngésző History API-ján keresztül, teljes oldalújratöltés nélkül, így az alkalmazásállapot (például a bejelentkezett felhasználó) navigáció közben megmarad.

**SPA és szerveroldali renderelés.** A FilmX erősen interaktív, hitelesítéshez kötött alkalmazás, amelynél a keresőoptimalizálás másodlagos. A SPA architektúra tiszta kliens–szerver szétválasztást ad, a REST API pedig más kliens (például mobilalkalmazás) számára is újrahasználható, ezért ez az indokolt választás.

## 3. Rétegezés és mappastruktúra

A kliensen belül három réteget különítünk el:

* **Megjelenítési réteg:** az oldalak és komponensek, amelyek a renderelésért és az eseménykezelésért felelnek, hálózati hívást közvetlenül nem végeznek.
* **Állapotréteg:** az egyedi hook-ok és a kontextus, amelyek az adatbetöltés életciklusát (betöltés, siker, hiba) és a megosztott állapotot kezelik.
* **Szolgáltatási réteg:** az `api` modulok, az egyetlen hely, ahol HTTP kérés indul. Ez elszigeteli a komponenseket az API részleteitől (útvonalak, fejlécek, hibaformátum). A film- és személyadatokat a backend kéri le a TMDB-től, így az API kulcs nem kerül a kliensre.

A tervezett mappastruktúra a `frontend/src` könyvtáron belül: `api` (szolgáltatási réteg), `auth` (hitelesítési kontextus és útvonalvédelem), `hooks` (egyedi hook-ok), `components` (elrendezési, kártya-, űrlap- és visszajelző komponensek), `pages` (az útvonalakhoz rendelt oldalak), `types` (közös típusdefiníciók) és `styles` (globális CSS).


## 4. Állapotkezelési stratégia

Az állapotot eredete és élettartama szerint négy kategóriába soroljuk, és mindegyikhez a legegyszerűbb megfelelő eszközt rendeljük.

* **Lokális UI-állapot** (űrlapmező értéke, megnyitott modális ablak): `useState` a komponensben.
* **URL-állapot** (aktív fül, szűrők, film azonosítója): React Router (`useParams`, `useSearchParams`).
* **Globális kliensállapot** (bejelentkezett felhasználó, értesítések): `useContext` és szolgáltató komponens (`AuthContext`).
* **Szerverállapot** (filmek, értékelések, vélemények, barátlista): egyedi `useAdat` hook, amely `useEffect` és `useState` segítségével kezeli az aszinkron betöltést.

A szerverállapotot szándékosan elkülönítjük a kliensállapottól, mert a távoli adat aszinkron, hibázhat, elavulhat, és megjelenítéséhez betöltési és hibaállapot is tartozik.

**Az adatbetöltés életciklusa.** Minden aszinkron lekérdezés ugyanazt az állapotgépet követi: betöltés, majd siker vagy hiba, ahonnan a függőségek változására vagy újrapróbálásra ismét betöltés állapotba lép. A `useAdat` hook a függőségi tömb változásakor újraindítja a lekérdezést, és a mellékhatás takarító (cleanup) függvényével elveti az elavult kérések válaszát, így gyors gépelésnél nem keletkezik versenyhelyzet (race condition). A hook leválasztás után nem módosít állapotot.

**Debounce.** A keresőmező értékét a `useKesleltetett` hook 400 ms-mal késlelteti, így a hálózati kérés csak a gépelés megszakadása után indul. Ez csökkenti a szerver és a külső API terhelését.

**Állapot felemelése és prop drilling elkerülése.** Ha két testvérkomponens ugyanazt az állapotot használja, az állapotot a legközelebbi közös szülő tartja (lifting state up). A bejelentkezett felhasználó adatát sok, egymástól távoli komponens igényli, ezért azt a `props` többszintű továbbadása helyett az `AuthContext` biztosítja.

**Optimista frissítés.** Az értékelés leadásakor a kliens a szerver válasza előtt azonnal megjeleníti az új értékelést, majd az aszinkron `PUT` kérés hibája esetén visszaállítja az előző állapotot, és hibaüzenetet jelenít meg. Ez gyors visszajelzést ad a felhasználónak.

## 5. Komponensfa hierarchia

main
└── BrowserRouter
    └── AuthProvider
        └── App (útvonaltábla)
            └── Layout
                ├── Fejlec
                ├── Outlet (aktuális oldal)
                │   ├── Fooldal
                │   │   ├── Hero
                │   │   └── FilmSor ── Poszter
                │   ├── Kereses
                │   │   ├── FulSav
                │   │   ├── KeresoMezo
                │   │   ├── SzuroPanel
                │   │   ├── TalalatLista ── FilmKartya | SzemelyKartya | TagKartya
                │   │   └── TovabbiakGomb
                │   ├── FilmOldal
                │   │   ├── FilmReszletek ── Csillagok, ListaGomb
                │   │   ├── SzereploLista
                │   │   ├── VelemenyUrlap
                │   │   └── VelemenyLista
                │   ├── SzemelyOldal
                │   ├── Belepes / Regisztracio
                │   └── VedettUtvonal
                │       ├── Profil
                │       │   ├── ProfilFejlec, ErtekelesEloszlas
                │       │   ├── BeallitasokUrlap ── AvatarValaszto
                │       │   └── UtolsoErtekelesek
                │       ├── Megnezendo
                │       └── Baratok
                ├── Lablec
                └── ToastTarolo

A tervezés alapelve a felelősségek szétválasztása. Az **oldalkomponensek** (`pages`) töltik be az adatot és kezelik az állapotot, a **prezentációs komponensek** (például `FilmKartya`, `Csillagok`, `Poszter`) kizárólag `props` alapján renderelnek, saját állapotuk nincs, ezért egyszerűen tesztelhetők és újrahasználhatók. A visszajelző segédkomponensek (`Toltes`, `Spinner`, `HibaSav`, `UresAllapot`, `MegerositoModal`) több oldalon is előfordulnak.

A `Csillagok` komponens a fél csillagos értékelést úgy valósítja meg, hogy minden csillag két kattintható zónából áll: a bal fél az n−0,5, a jobb fél az n értéket adja. Az aktuális értékre ismét kattintva az értékelés törlődik.


A fülek váltásával a találati lista elemtípusa változik (`FilmKartya`, `SzemelyKartya`, `TagKartya`). A műfaj- és rendezésválasztó csak a Filmek fülön látható. A találatok lapozva érkeznek: a "További találatok betöltése" gomb a következő oldalt kéri le, és hozzáfűzi a listához. A Tagok fülön a barátgomb állapota (hozzáadás, függőben, barát) a kapcsolat státuszától függ.

## 6. Vizuális visszajelzések

Minden aszinkron művelethez négy állapotot tervezünk meg: betöltés, siker, üres eredmény és hiba. Az egységes megjelenítést a `Toltes` segédkomponens biztosítja.

**Betöltési állapot.** Rövid, helyi betöltésnél körkörös spinner és "Betöltés..." szöveg jelenik meg `role="status"` és `aria-live` attribútummal, hogy a képernyőolvasó is jelezze. Hosszabb betöltésnél a plakátrácsban vázkártyák (skeleton) helyettesítik a végleges elemeket, ezzel elkerülhető az elrendezés hirtelen megváltozása (layout shift). Frissítésnél a korábbi tartalom megmarad, és csak a művelet gombja mutat betöltésjelzőt.

**Hibaállapot.** A `HibaSav` komponens `role="alert"` szerepkörrel jeleníti meg a hibaüzenetet és egy újrapróbálás gombot. Az üzenet a státuszkód szerint különbözik: `401` esetén (lejárt munkamenet) a kliens a bejelentkezési oldalra irányít, `403` a jogosultság hiányát jelzi, `404` a nem található tartalmat, `422` a mezőhöz kötött érvénytelen bemenetet, `500` és hálózati hiba esetén pedig általános, újrapróbálható hibaüzenet jelenik meg. Egy szekció hibája nem blokkolja az oldal többi részét.

**Üres állapot.** Az üres lista nem hibaként jelenik meg, hanem tájékoztató üzenettel és a következő lehetséges művelet gombjával (például a megnézendő lista üres, ezért a "Filmek böngészése" gomb jelenik meg).

## 7. Űrlapkezelés és validáció

Az űrlapok kontrollált komponensek: a mezők értékét a komponens állapota tartja, az `onChange` kezelő minden módosításnál frissíti, az `onSubmit` kezelő pedig a validáció után indítja az aszinkron kérést. A beküldés ideje alatt a gomb letiltott, így a duplikált beküldés kizárt.

A főbb validációs szabályok: a felhasználónév kötelező, 2–30 karakter hosszú, és csak betűket, számokat és aláhúzásjelet tartalmazhat; a jelszó legalább 8 karakter, a megerősítésnek egyeznie kell vele; a bemutatkozás legfeljebb 200 karakter; a vélemény kötelező és legfeljebb 500 karakter; az értékelés a vezérlő felépítése miatt csak érvényes, 0,5-ös lépésközű érték lehet. A szerver által visszaadott mezőszintű hibákat (például foglalt felhasználónév) a kliens a megfelelő mező alatt jeleníti meg, a hibás mezőhöz `aria-invalid` és `aria-describedby` kapcsolódik.

## 8. Reszponzivitás, hozzáférhetőség és teljesítmény

**Reszponzivitás.** A felület CSS média lekérdezésekkel igazodik a kijelzőmérethez: 800 képpont felett többoszlopos kártyarács, vízszintes menü és háromoszlopos profilsáv jelenik meg, alatta egyoszlopos elrendezés és tördelhető menü. A plakátrácsok `auto-fill` rácsdefinícióval automatikusan alkalmazkodnak a szélességhez. A megjelenés CSS egyedi tulajdonságokra (`:root` változók) épül, így a sötét filmes téma egy helyen módosítható.

## 9. Tesztelési stratégia

Az egységteszteket (Vitest) a tiszta függvényekre és a validációs szabályokra írjuk. A komponenstesztek (React Testing Library) a `Csillagok` (kattintás a bal és jobb félre, törlés), a kártyák, az űrlapok és a `Toltes` állapotait ellenőrzik, a hookok (`useAdat`, `useKesleltetett`) állapotátmeneteit a `renderHook` segítségével teszteljük. Az integrációs tesztek szimulált REST API válaszokkal (Mock Service Worker) futtatják az oldalakat siker, `401` és `500` esetben..

## 10. Kiindulási állapot és ütemterv

A tervezést egy egyszerűsített frontend prototípus (React, TypeScript, Vite) támogatja, amely a terv egy részhalmazát igazolja: `Fejlec`, `FilmKartya`, `Csillagok` (fél csillagos értékelés), `SzemelyKartya` és `TagKartya` komponensek, valamint `Fooldal`, `Kereses` (film, rendező, színész és tag fülekkel) és `Profil` oldalak. Az állapotkezelés `useState` és `useEffect` alapú, az értékelések az `App` komponensben vannak tárolva (állapot felemelése), az adatforrás pedig a TMDB REST API aszinkron `fetch` hívásokkal. A prototípusban az oldalváltás egy állapotváltozóval és feltételes rendereléssel történik, amelyet a tervezett rendszerben a React Router vált fel.
