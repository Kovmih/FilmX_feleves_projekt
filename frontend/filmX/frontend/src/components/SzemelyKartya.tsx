import type { Szemely } from "../types";

export default function SzemelyKartya({ szemely }: { szemely: Szemely }) {
  const reszleg = szemely.reszleg === "Directing" ? "Rendező" : szemely.reszleg === "Acting" ? "Színész" : szemely.reszleg;

  return (
    <div className="film-kartya">
      <div className="kor" style={szemely.kep ? { backgroundImage: `url('${szemely.kep}')` } : undefined}>
        {!szemely.kep && "👤"}
      </div>
      <div>
        <h3>{szemely.nev}</h3>
        <p>{reszleg}</p>
      </div>
    </div>
  );
}
