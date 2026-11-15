import express from 'express';
import connection from './database.js';
const erkezesRouter = express.Router();
erkezesRouter.get('/', async (req, res) => {
    const sql = 'SELECT * FROM erkezes';
    try {
        const [rows] = await connection.query(sql);
        res.status(200).send(rows);
    } catch (error) {
        console.error("Hiba a lekérdezés során:", error);
        res.sendStatus(500);
    }

});

erkezesRouter.post('/', async (req, res) => {
    try {
        const { gyumolcsid, mennyiseg, egysegar } = req.body ?? {};
        if (!gyumolcsid || !mennyiseg || !egysegar) {
            return res.status(400).send({ error: 'Hiányzó adat(ok)' });
        }
        const sql = "INSERT INTO `erkezes` (`gyumolcsid`, `mennyiseg`, `egysegar`) VALUES (?, ?, ?);";
        const [result] = await connection.query(sql, [gyumolcsid, mennyiseg, egysegar]);
        res.status(201).send({ message: "Készlet hozzáadva", affectedRows: result.affectedRows });
    } catch (error) {
        res.status(500).send({ error: error.message });
    }
});
// Az erkezes táblának nincs egyedi azonosító oszlopa (csak gyumolcsid, mennyiseg, egysegar,
// erkezett), ezért egy érkezés módosításához a gyümölcsöt és az érkezés időpontját is meg kell adni.
erkezesRouter.put('/', async (req, res) => {
    const { gyumolcsid, erkezett, mennyiseg, egysegar } = req.body ?? {};
    if (!gyumolcsid || !erkezett || !mennyiseg || !egysegar) {
        return res.status(400).send({ error: 'Hiányzó adat(ok)' });
    }
    try {
        const sql = "UPDATE `erkezes` SET `mennyiseg` = ?, `egysegar` = ? WHERE `gyumolcsid` = ? AND `erkezett` = ?";
        const [result] = await connection.query(sql, [mennyiseg, egysegar, gyumolcsid, erkezett]);
        if (result.affectedRows === 0) return res.status(404).send({ error: 'Nincs ilyen érkezés' });
        res.status(200).send({ message: "Készlet módosítva" });
    } catch (error) {
        res.status(500).send({ error: error.message });
    }
});
export default erkezesRouter;
