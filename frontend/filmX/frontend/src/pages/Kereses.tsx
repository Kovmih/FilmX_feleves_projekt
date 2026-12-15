import { useEffect, useState } from "react";
import { keresFilmek, keresSzemelyek, nepszeruFilmek } from "../api";
import { TAGOK } from "../adatok";
import FilmKartya from "../components/FilmKartya";
import SzemelyKartya from "../components/SzemelyKartya";
import TagKartya from "../components/TagKartya";
import type { ErtekelesProps, Film, Ful, Szemely } from "../types";

const FULEK: { kulcs: Ful; nev: string; placeholder: string }[] = [
  { kulcs: "filmek", nev: "Filmek", placeholder: "Film címe..." },
  { kulcs: "rendezok", nev: "Rendezők", placeholder: "Rendező neve..." },
  { kulcs: "szineszek", nev: "Színészek", placeholder: "Színész neve..." },
  { kulcs: "tagok", nev: "Tagok", placeholder: "Felhasználónév..." }
];

export default function Kereses({ ertekelesek, ertekel }: ErtekelesProps) {
  const [ful, setFul] = useState<Ful>("filmek");
  const [szoveg, setSzoveg] = useState("");
  const [filmek, setFilmek] = useState<Film[]>([]);
  const [szemelyek, setSzemelyek] = useState<Szemely[]>([]);
  const [betolt, setBetolt] = useState(false);
  const [hiba, setHiba] = useState("");

  // A rendezők és színészek ugyanabból a személykeresésből jönnek
  const forras = ful === "filmek" ? "filmek" : ful === "tagok" ? "tagok" : "szemelyek";

  // Új keresés indul, ha a szöveg vagy a forrás változik (gépelés után 0,4 mp-cel)
  useEffect(() => {
    if (forras === "tagok") return;
    let aktualis = true; // ha közben újabb keresés indul, a régi választ eldobjuk
    const idozito = setTimeout(async () => {
      setBetolt(true);
      setHiba("");
      try {
        const q = szoveg.trim();
        if (forras === "filmek") {
          const l = q ? await keresFilmek(q) : await nepszeruFilmek();
          if (aktualis) setFilmek(l);
        } else {
          const l = await keresSzemelyek(q);
          if (aktualis) setSzemelyek(l);
        }
      } catch (e) {
        if (aktualis) setHiba((e as Error).message);
      } finally {
        if (aktualis) setBetolt(false);
      }
    }, 400);
    return () => { aktualis = false; clearTimeout(idozito); };
  }, [szoveg, forras]);

  const rendezok = szemelyek.filter(s => s.reszleg === "Directing");
  const szineszek = szemelyek.filter(s => s.reszleg === "Acting");
  const tagok = TAGOK.filter(t => t.nev.toLowerCase().includes(szoveg.toLowerCase()));
  const darab = { filmek: filmek.length, rendezok: rendezok.length, szineszek: szineszek.length, tagok: tagok.length }[ful];

  return (
    <main>
      <h2 className="cim">Keresés</h2>
      <div className="fulek">
        {FULEK.map(f => (
          <button key={f.kulcs} type="button" className={f.kulcs === ful ? "aktiv" : ""} onClick={() => setFul(f.kulcs)}>
            {f.nev}
          </button>
        ))}
      </div>
      <input
        type="search"
        placeholder={FULEK.find(f => f.kulcs === ful)?.placeholder}
        value={szoveg}
        onChange={e => setSzoveg(e.target.value)}
      />
      <p style={{ margin: "12px 0" }}>{betolt ? "Betöltés..." : hiba ? "Hiba: " + hiba : `${darab} találat`}</p>
      <section className="filmek">
        {ful === "filmek" && filmek.map(f => (
          <FilmKartya key={f.id} film={f} ertek={ertekelesek[f.id] ?? 0} onErtekel={n => ertekel(f.id, n)} />
        ))}
        {ful === "rendezok" && rendezok.map(s => <SzemelyKartya key={s.id} szemely={s} />)}
        {ful === "szineszek" && szineszek.map(s => <SzemelyKartya key={s.id} szemely={s} />)}
        {ful === "tagok" && tagok.map(t => <TagKartya key={t.id} tag={t} />)}
      </section>
    </main>
  );
}
