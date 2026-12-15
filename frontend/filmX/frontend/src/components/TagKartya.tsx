import type { Tag } from "../types";

export default function TagKartya({ tag }: { tag: Tag }) {
  return (
    <div className="film-kartya">
      <div className="kor">{tag.nev[0]}</div>
      <div>
        <h3>{tag.nev}</h3>
        <p>{tag.bio}</p>
      </div>
    </div>
  );
}
