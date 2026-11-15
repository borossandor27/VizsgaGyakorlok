import express from "express";
import cors from "cors";
import pool from "./database.js";

const app = express();
const port = 3000;
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// GET /api/ingatlan visszaadja az összes ingatlant 200-as státusszal
app.get("/api/ingatlan", async (req, res) => {
    let query = "SELECT ingatlanok.id, kategoriak.nev AS kategoria, ingatlanok.leiras, ingatlanok.hirdetesDatuma, ingatlanok.tehermentes, ingatlanok.ar, ingatlanok.kepUrl FROM ingatlanok JOIN kategoriak ON ingatlanok.kategoria=kategoriak.id;";

    try {
        const [rows] = await pool.query(query);
        res.status(200).json(rows);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Hiba a lekérdezés során' });
    }
});
app.get('/api/kategoriak', async (req, res) => {
    const query = "SELECT * FROM kategoriak;";
    try {
        const [rows] = await pool.query(query);
        res.status(200).json(rows);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Hiba a lekérdezés során' });
    }
});
// POST /api/ingatlan létrehoz egy új ingatlant JSON body alapján
app.post("/api/ujingatlan", async (req, res) => {
    const { kategoria, leiras, hirdetesDatuma, tehermentes, ar, kepUrl } = req.body ?? {};
    if (typeof kategoria !== 'number' 
        || typeof leiras !== 'string' 
        || typeof hirdetesDatuma !== 'string' 
        || typeof tehermentes !== 'boolean' 
        || typeof ar !== 'number' 
        || typeof kepUrl !== 'string') {
        res.status(400).json({ error: 'Hiányos adatok' });
        return;
    }
    const query = "INSERT INTO ingatlanok (kategoria, leiras, hirdetesDatuma, tehermentes, ar, kepUrl) VALUES (?, ?, ?, ?, ?, ?);";
    try {
        // A tehermentes oszlop enum('true','false'), ezért szövegként mentjük.
        // (A logikai false számként 0 lenne, ami az enum-ban érvénytelen érték.)
        const [result] = await pool.query(query, [kategoria, leiras, hirdetesDatuma, String(tehermentes), ar, kepUrl]);
        res.status(201).json({ id: result.insertId });
    } catch (error) {
        console.error(error);
        res.status(400).json({ error: 'Hiba az új ingatlan létrehozása során' });
    }
});

// DELETE /api/ingatlan/:id törli az adott azonosítójú ingatlant
app.delete("/api/ingatlan/:id", async (req, res) => {
    const id = req.params.id;
    if (isNaN(id)) {
        res.status(400).json({ error: 'Az azonosító nem szám' });
        return;
    }

    const query = "DELETE FROM ingatlanok WHERE id = ?;";
    try {
        const [result] = await pool.query(query, [id]);
        // A nem létező rekord törlése nem hiba az adatbázisnak, ezt az érintett sorok számából látjuk
        if (result.affectedRows === 0) {
            res.status(404).json({ error: 'Az ingatlan nem létezik.' });
            return;
        }
        res.status(204).end();
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Hiba a törlés során' });
    }
});

app.listen(port, () => {
    console.log(`Server is running at http://localhost:${port}`);
});