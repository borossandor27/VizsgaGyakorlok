import { useState, useEffect } from "react";
import "bootstrap/dist/css/bootstrap.min.css";

// A mai dátum ÉÉÉÉ-HH-NN formában (a dátum mező ezt várja)
const maiDatum = () => new Date().toISOString().split("T")[0];

export function NewAdForm() {
  // A kezdőértéket közvetlenül adjuk meg, nem effektben állítjuk be
  const [hirdetesDatuma, setHirdetesDatuma] = useState(maiDatum);
  const [ar, setAr] = useState(1000000);
  const [categories, setCategories] = useState([]);
  const [selectedCategory, setSelectedCategory] = useState("");
  const [leiras, setLeiras] = useState("");
  const [tehermentes, setTehermentes] = useState(false);
  const [kepUrl, setKepUrl] = useState("");
  const [hibaUzenet, setHibaUzenet] = useState(""); // 🔥 Hibaüzenet tárolása

  useEffect(() => {
    fetch("http://localhost:3000/api/kategoriak")
      .then((response) => {
        if (!response.ok) throw new Error(`HTTP hiba: ${response.status}`);
        return response.json();
      })
      .then((data) => {
        setCategories(data);
      })
      .catch((error) => {
        console.error("Hiba történt a kategóriák betöltésekor:", error);
      });
  }, []);

  const handleSubmit = async (event) => {
    event.preventDefault();
    setHibaUzenet(""); // 🔥 Előző hiba törlése

    const newAd = {
      kategoria: Number(selectedCategory),
      hirdetesDatuma,
      leiras,
      tehermentes,
      ar: Number(ar),
      kepUrl,
    };

    try {
      const response = await fetch("http://localhost:3000/api/ujingatlan", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(newAd),
      });
      const data = await response.json();
      // A fetch 4xx/5xx válasznál nem dob hibát, ezért ellenőrizni kell
      if (!response.ok) throw new Error(data.error);

      console.log("Sikeres feltöltés:", data);
      alert("Hirdetés sikeresen elküldve!");

      // Mezők törlése sikeres beküldés után
      setSelectedCategory("");
      setHirdetesDatuma(maiDatum());
      setLeiras("");
      setTehermentes(false);
      setAr(1000000);
      setKepUrl("");
    } catch (error) {
      console.error("Hiba történt:", error.message);
      setHibaUzenet("Nem sikerült elküldeni a hirdetést. Kérjük, próbálja újra!"); // 🔥 Hibaüzenet beállítása
    }
  };

  return (
    <div className="col-4 mx-auto">
      <h2>Ingatlan hirdetés feladása</h2>
      <form onSubmit={handleSubmit}>
        <div className="mb-3">
          <label className="form-label">Ingatlan kategóriája</label>
          <select className="form-select" value={selectedCategory} onChange={(e) => setSelectedCategory(e.target.value)}>
            <option value="">Kérem válasszon...</option>
            {categories.map((category) => (
              <option key={category.id} value={category.id}>
                {category.nev}
              </option>
            ))}
          </select>
        </div>

        <div className="mb-3">
          <label htmlFor="HirdetesDatuma" className="form-label">Hirdetés dátuma</label>
          <input
            type="date"
            id="HirdetesDatuma"
            className="form-control"
            value={hirdetesDatuma}
            onChange={(e) => setHirdetesDatuma(e.target.value)}
          />
        </div>

        <div className="mb-3">
          <label htmlFor="leiras" className="form-label">Ingatlan leírása</label>
          <textarea id="leiras" rows="3" className="form-control" value={leiras} onChange={(e) => setLeiras(e.target.value)}></textarea>
        </div>

        <div className="form-check mb-3">
          <input
            type="checkbox"
            id="tehermentes"
            className="form-check-input"
            checked={tehermentes}
            onChange={(e) => setTehermentes(e.target.checked)}
          />
          <label htmlFor="tehermentes" className="form-check-label ms-2">Tehermentes</label>
        </div>

        <div className="mb-3">
          <label htmlFor="ar" className="form-label">Ár (Ft)</label>
          <input
            type="number"
            id="ar"
            className="form-control"
            step={10000}
            value={ar}
            onChange={(e) => setAr(Number(e.target.value))}
          />
        </div>

        <div className="mb-3">
          <label htmlFor="kepUrl" className="form-label">Kép URL</label>
          <input
            type="url"
            id="kepUrl"
            className="form-control"
            placeholder="http://"
            value={kepUrl}
            onChange={(e) => setKepUrl(e.target.value)}
          />
        </div>

        <button type="submit" className="btn btn-primary">Küldés</button>

        {/* Hibaüzenet megjelenítése Bootstrap alerttel */}
        {hibaUzenet && (
          <div className="alert alert-danger mt-3" role="alert">
            {hibaUzenet}
          </div>
        )}
      </form>
    </div>
  );
}

export default NewAdForm;
