import { db } from '../db.js';

export const createOrder = async (req, res) => {
  // A rendelő azonosítóját a tokenből vesszük, nem a kérés törzséből,
  // különben bárki más nevében is leadhatna rendelést.
  const felhaszalo_id = req.user.id;
  const { konyv_id, mennyiseg } = req.body ?? {};
  if (!konyv_id || !mennyiseg) {
    return res.status(400).json({ error: 'Hiányzó adatok' });
  }
  const datum = new Date().toISOString().split('T')[0]; // csak év-hónap-nap

  try {
    await db.query(
      'INSERT INTO rendelesek (felhaszalo_id, konyv_id, mennyiseg, datum) VALUES (?, ?, ?, ?)',
      [felhaszalo_id, konyv_id, mennyiseg, datum]
    );
    res.status(201).json({ message: 'Rendelés sikeresen rögzítve' });
  } catch (err) {
    res.status(500).json({ error: 'Adatbázis hiba' });
  }
};

export const getOrdersByUser = async (req, res) => {
  const userId = req.params.userId;

  // Csak a saját rendeléseit kérdezheti le a felhasználó
  if (String(req.user.id) !== String(userId)) {
    return res.status(403).json({ error: 'Nincs jogosultság' });
  }

  try {
    const [rows] = await db.query(
      `SELECT r.rendeles_id, r.mennyiseg, r.datum, k.cim, k.ar
       FROM rendelesek r
       JOIN konyvek k ON r.konyv_id = k.konyv_id
       WHERE r.felhaszalo_id = ?`,
      [userId]
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: 'Adatbázis hiba' });
  }
};
