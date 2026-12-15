import type { Oldal } from "../types";

interface Props {
  oldal: Oldal;                  // melyik oldal van most megnyitva
  valt: (uj: Oldal) => void;     // függvény, amivel oldalt lehet váltani
}

const LINKEK: { kulcs: Oldal; nev: string }[] = [
  { kulcs: "fooldal", nev: "Főoldal" },
  { kulcs: "kereses", nev: "Keresés" },
  { kulcs: "profil", nev: "Profil" }
];

export default function Fejlec({ oldal, valt }: Props) {
  return (
    <header className="fejlec">
      <span className="logo">Filmex</span>
      <nav className="menu">
        <ul>
          {LINKEK.map(l => (
            <li key={l.kulcs}>
              <a
                href="#"
                aria-current={oldal === l.kulcs ? "page" : undefined}
                onClick={e => { e.preventDefault(); valt(l.kulcs); }}
              >
                {l.nev}
              </a>
            </li>
          ))}
        </ul>
      </nav>
    </header>
  );
}
