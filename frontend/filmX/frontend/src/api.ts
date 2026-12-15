import type { Film, Szemely } from "./types";

// A kulcs a projekt .env fájljában van (VITE_TMDB_KEY), nem a kódban
const KULCS = import.meta.env.VITE_TMDB_KEY as string;
const KEP = "https://image.tmdb.org/t/p/w185";

// Közös hívás: elküldi a kérést a TMDB-nek, és visszaadja a választ
async function hivas(utvonal: string, param: Record<string, string> = {}) {
  const p = new URLSearchParams({ api_key: KULCS, language: "hu-HU", ...param });
  const valasz = await fetch(`https://api.themoviedb.org/3${utvonal}?${p}`);
  if (!valasz.ok) throw new Error("TMDB hiba: " + valasz.status);
  return valasz.json();
}

// A TMDB mezőit átalakítjuk a mi típusainkra (m: any, mert a TMDB válasza ismeretlen alakú)
const filmme = (m: any): Film => ({
  id: m.id,
  cim: m.title,
  ev: (m.release_date || "").slice(0, 4) || "?",
  poszter: m.poster_path ? KEP + m.poster_path : null,
  leiras: m.overview || "Nincs magyar leírás."
});

export async function nepszeruFilmek(): Promise<Film[]> {
  const d = await hivas("/movie/popular");
  return d.results.map(filmme);
}

export async function keresFilmek(q: string): Promise<Film[]> {
  const d = await hivas("/search/movie", { query: q });
  return d.results.map(filmme);
}

// Üres keresésnél a népszerű személyek jönnek
export async function keresSzemelyek(q: string): Promise<Szemely[]> {
  const d = q ? await hivas("/search/person", { query: q }) : await hivas("/person/popular");
  return d.results.map((p: any): Szemely => ({
    id: p.id,
    nev: p.name,
    reszleg: p.known_for_department || "",
    kep: p.profile_path ? KEP + p.profile_path : null
  }));
}

// Egy film rendezői és főbb szereplői
export async function szereplok(filmId: number) {
  const d = await hivas(`/movie/${filmId}/credits`);
  return {
    rendezok: d.crew.filter((c: any) => c.job === "Director").map((c: any) => c.name) as string[],
    szineszek: d.cast.slice(0, 5).map((c: any) => `${c.name} (${c.character})`) as string[]
  };
}
