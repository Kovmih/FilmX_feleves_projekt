import { useEffect, useState } from "react";
import { nepszeruFilmek } from "../api";
import FilmKartya from "../components/FilmKartya";
import type { ErtekelesProps, Film } from "../types";

export default function Fooldal({ ertekelesek, ertekel }: ErtekelesProps) {
  const [filmek, setFilmek] = useState<Film[]>([]);
  const [betolt, setBetolt] = useState(true);
  const [hiba, setHiba] = useState("");

  // useEffect: az oldal megjelenésekor egyszer lefut ([] = nincs figyelt változó)
  useEffect(() => {
    nepszeruFilmek()
      .then(setFilmek)
      .catch((e: Error) => setHiba(e.message))
      .finally(() => setBetolt(false));
  }, []);

  return (
    <main>
      <h2 className="cim">Népszerű filmek</h2>
      {betolt && <p>Betöltés...</p>}
      {hiba && <p>Hiba: {hiba}</p>}
      <section className="filmek">
        {filmek.map(f => (
          <FilmKartya key={f.id} film={f} ertek={ertekelesek[f.id] ?? 0} onErtekel={n => ertekel(f.id, n)} />
        ))}
      </section>
    </main>
  );
}
