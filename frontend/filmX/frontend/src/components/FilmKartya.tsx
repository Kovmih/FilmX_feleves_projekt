import { useState } from "react";
import { szereplok } from "../api";
import type { Film } from "../types";
import Csillagok from "./Csillagok";

interface Props {
  film: Film;
  ertek: number;
  onErtekel: (csillag: number) => void;
}

export default function FilmKartya({ film, ertek, onErtekel }: Props) {
  // A szereplők csak akkor töltődnek be, ha a felhasználó kéri
  const [stab, setStab] = useState<{ rendezok: string[]; szineszek: string[] } | null>(null);
  const [hiba, setHiba] = useState("");

  const mutat = async () => {
    try { setStab(await szereplok(film.id)); } catch (e) { setHiba((e as Error).message); }
  };

  return (
    <div className="film-kartya">
      <div className="mini" style={film.poszter ? { backgroundImage: `url('${film.poszter}')` } : undefined}></div>
      <div>
        <h3>{film.cim}</h3>
        <p>{film.ev}</p>
        {stab ? (
          <>
            <p>Rendező: {stab.rendezok.join(", ") || "–"}</p>
            <p>Szereplők: {stab.szineszek.join(", ") || "–"}</p>
          </>
        ) : (
          <button type="button" className="gomb kicsi" onClick={mutat}>Rendező és szereplők</button>
        )}
        {hiba && <p>{hiba}</p>}
        <Csillagok ertek={ertek} onValt={onErtekel} />
      </div>
    </div>
  );
}
