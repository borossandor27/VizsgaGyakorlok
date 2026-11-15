import express from "express";
import connection from "./database.js";
const gyumolcsRouter = express.Router();
gyumolcsRouter.use(express.json());
gyumolcsRouter.use(express.urlencoded({ extended: true }));

async function getFruits() {
  try {
    const [rows] = await connection.query('SELECT * FROM gyumolcs');
    return rows; // A sorokat visszaadja
  } catch (error) {
    console.error('Hiba történt a lekérdezés során:', error.message);
    throw error; // Ha akarod, feldobhatod a hibát a hívónak
  }
}
async function getFruit(id) {
  try {
    const [rows] = await connection.query('SELECT * FROM gyumolcs where gyumolcsid = ?', [id]);
    return rows; // A sorokat visszaadja
  } catch (error) {
    console.error('Hiba történt a lekérdezés során:', error.message);
    throw error; // Ha akarod, feldobhatod a hibát a hívónak
  }
}

gyumolcsRouter.get('/', (req, res) =>
  getFruits()
    .then(data => res.status(200).send(data))
    .catch(err => res.status(500).send({ 'Hiba': err.message }))
);

gyumolcsRouter.get('/:gyumolcsid', (req, res) => {
  getFruit(req.params.gyumolcsid)
    .then(data => {
      if (data.length === 0) return res.status(404).send({ 'Hiba': 'Nincs ilyen gyümölcs' });
      res.status(200).send(data);
    })
    .catch(err => res.status(500).send({ 'Hiba': err.message }))
});

gyumolcsRouter.post('/', async (req, res) => {
  // kapott adatok ellenőrzése
  try {
    const { nev, megjegyzes, nev_eng, alt_szoveg, src } = req.body ?? {};
    if (!nev || !megjegyzes || !nev_eng || !alt_szoveg || !src) {
      return res.status(400).send({ error: 'Hiányzó adat(ok)' });
    }
    const sql = "INSERT INTO `gyumolcs` (`nev`, `megjegyzes`, `nev_eng`, `alt_szoveg`, `src`) VALUES (?, ?, ?, ?, ?);";
    const [result] = await connection.query(sql, [nev, megjegyzes, nev_eng, alt_szoveg, src]);
    res.status(201).send({ message: "Gyümölcs hozzáadva", id: result.insertId });
  } catch (error) {
    res.status(500).send({ error: error.message });
  }
});

// A lekérdezést meg kell várni (await), különben a választ a mentés előtt küldjük el,
// és az adatbázis hibája észrevétlen marad.
gyumolcsRouter.put('/:gyumolcsid', async (req, res) => {
  const sql = "UPDATE `gyumolcs` SET `nev`= ?,`megjegyzes`= ?,`nev_eng`= ?,`alt_szoveg`= ?,`src`= ? WHERE `gyumolcsid`= ?";
  const { nev, megjegyzes, nev_eng, alt_szoveg, src } = req.body ?? {};
  if (!nev || !megjegyzes || !nev_eng || !alt_szoveg || !src) {
    return res.status(400).send({ error: 'Hiányzó adat(ok)' });
  }
  try {
    const [result] = await connection.query(sql, [nev, megjegyzes, nev_eng, alt_szoveg, src, req.params.gyumolcsid]);
    if (result.affectedRows === 0) return res.status(404).send({ error: 'Nincs ilyen gyümölcs' });
    res.status(200).send({ message: "Gyümölcs módosítva", id: req.params.gyumolcsid });
  } catch (error) {
    res.status(500).send({ error: error.message });
  }
});

gyumolcsRouter.delete('/:gyumolcsid', async (req, res) => {
  try {
    const sql = "DELETE FROM gyumolcs WHERE gyumolcsid = ?";
    const [result] = await connection.query(sql, [req.params.gyumolcsid]);
    if (result.affectedRows === 0) return res.status(404).send({ error: 'Nincs ilyen gyümölcs' });
    res.status(200).send({ message: "Gyümölcs törölve", id: req.params.gyumolcsid });
  } catch (error) {
    res.status(500).send({ error: error.message });
  }
});

export default gyumolcsRouter;
