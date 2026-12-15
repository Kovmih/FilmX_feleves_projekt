// Már nincs saját state-je: az értéket a szülő adja (props), és a szülőt értesíti változáskor.
// Minden csillag két kattintható félből áll: bal fél = fél csillag, jobb fél = egész csillag.
interface Props {
  ertek: number;                 // 0, 0.5, 1, ... 5
  onValt: (uj: number) => void;
}

export default function Csillagok({ ertek, onValt }: Props) {
  // Ugyanarra az értékre kattintva törlődik az értékelés
  const valaszt = (n: number) => onValt(ertek === n ? 0 : n);

  return (
    <div className="csillag-input">
      {[1, 2, 3, 4, 5].map(n => {
        const allapot = ertek >= n ? "teli" : ertek >= n - 0.5 ? "fel" : "";
        return (
          <span key={n} className={"csillag " + allapot}>
            <button type="button" className="fel-gomb" aria-label={`${n - 0.5} csillag`} onClick={() => valaszt(n - 0.5)} />
            <button type="button" className="egesz-gomb" aria-label={`${n} csillag`} onClick={() => valaszt(n)} />
            ★
          </span>
        );
      })}
      <span className="szam">{ertek > 0 ? ertek : "–"}</span>
    </div>
  );
}
