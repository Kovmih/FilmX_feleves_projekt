// Egy film adatai (a TMDB válaszából ezeket a mezőket tartjuk meg)
export interface Film {
  id: number;
  cim: string;
  ev: string;
  poszter: string | null; // a plakát képének címe
  leiras: string;
}

// Egy személy (színész, rendező...) a TMDB-ből
export interface Szemely {
  id: number;
  nev: string;
  reszleg: string; // "Acting" = színész, "Directing" = rendező
  kep: string | null;
}

// Tagok (egyelőre beégetve, a backend után adatbázisból jönnek)
export interface Tag {
  id: number;
  nev: string;
  bio: string;
}

// Filmazonosító → csillagok száma (0.5-ös lépésekkel, 0 = nincs értékelve)
export type Ertekelesek = Record<number, number>;

// Az értékelést kezelő oldalak ezt kapják az App-tól
export interface ErtekelesProps {
  ertekelesek: Ertekelesek;
  ertekel: (filmId: number, csillag: number) => void;
}

export type Oldal = "fooldal" | "kereses" | "profil";
export type Ful = "filmek" | "rendezok" | "szineszek" | "tagok";
