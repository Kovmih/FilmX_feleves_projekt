import { useState } from "react";
import Fejlec from "./components/Fejlec";
import Fooldal from "./pages/Fooldal";
import Kereses from "./pages/Kereses";
import Profil from "./pages/Profil";
import type { Ertekelesek, Oldal } from "./types";

export default function App() {
  const [oldal, setOldal] = useState<Oldal>("fooldal");
  // Az értékeléseket itt tároljuk, hogy oldalváltáskor se vesszenek el
  const [ertekelesek, setErtekelesek] = useState<Ertekelesek>({});

  const ertekel = (filmId: number, csillag: number) =>
    setErtekelesek(elozo => ({ ...elozo, [filmId]: csillag }));

  const kozos = { ertekelesek, ertekel };

  return (
    <>
      <Fejlec oldal={oldal} valt={setOldal} />
      {oldal === "fooldal" && <Fooldal {...kozos} />}
      {oldal === "kereses" && <Kereses {...kozos} />}
      {oldal === "profil" && <Profil ertekelesek={ertekelesek} />}
    </>
  );
}
