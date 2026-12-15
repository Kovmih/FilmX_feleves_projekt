import { useState } from "react";
import type { Ertekelesek } from "../types";

export default function Profil({ ertekelesek }: { ertekelesek: Ertekelesek }) {
  const [nev, setNev] = useState("Felhasználónév");

  // Statisztika az értékelésekből (a 0 = törölt értékelés nem számít)
  const ertekeltek = Object.values(ertekelesek).filter(n => n > 0);
  const atlag = ertekeltek.length
    ? (ertekeltek.reduce((osszeg, n) => osszeg + n, 0) / ertekeltek.length).toFixed(1)
    : "–";

  return (
    <main>
      <h2 className="cim">Profil</h2>
      <p>Üdv, <strong>{nev}</strong>!</p>
      <p style={{ margin: "12px 0" }}>Értékelt filmek: <strong>{ertekeltek.length}</strong> • Átlag: <strong>{atlag}</strong> ★</p>
      <p style={{ margin: "12px 0" }}>Változtasd meg a neved:</p>
      <input value={nev} onChange={e => setNev(e.target.value)} />
    </main>
  );
}
