import { useEffect, useState } from "react";
import OfferCard from "../components/OfferCard";

const baseUrl = "http://localhost:3000/api/ingatlan";

export function Offers() {
  const [ingatlanok, setIngatlanok] = useState([]);
  const [hiba, setHiba] = useState("");

  // Az üres függőségi tömb a useEffect második paramétere.
  // (Korábban a zárójelen kívül állt – useEffect(() => {...}),[]; –, így az effekt
  // minden renderelés után lefutott, és végtelen lekérés-ciklust okozott.)
  useEffect(() => {
    fetch(baseUrl)
      .then((response) => {
        if (!response.ok) throw new Error(`HTTP hiba: ${response.status}`);
        return response.json();
      })
      .then((data) => setIngatlanok(data))
      .catch((error) => {
        console.error("Hiba az ajánlatok betöltésekor:", error);
        setHiba("Nem sikerült betölteni az ajánlatokat.");
      });
  }, []);

  return (
    <div>
      <h2>Aktuális ajánlataink</h2>
      {hiba && <p>{hiba}</p>}
      <div id="cards">
        {ingatlanok.map((ingatlan) => (
          <OfferCard
            key={ingatlan.id}
            title={ingatlan.kategoria}
            description={ingatlan.leiras}
            date={ingatlan.hirdetesDatuma}
            img={ingatlan.kepUrl}
          />
        ))}
      </div>
    </div>
  );
}

export default Offers;
