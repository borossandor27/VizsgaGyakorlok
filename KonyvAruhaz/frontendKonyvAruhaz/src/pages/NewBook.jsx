import { useState } from 'react';
import { useNavigate } from 'react-router-dom';

// Új könyv hozzáadása űrlap. A mezők nevei megegyeznek a backend (konyvek tábla) oszlopaival.
const URES = { cim: '', szerzo: '', kiado: '', kiadas_ev: '', isbn: '', leiras: '', boritokep: '', ar: '', keszleten: 'false' };

const NewBook = () => {
    const navigate = useNavigate();
    const [konyv, setKonyv] = useState(URES);
    const [hiba, setHiba] = useState('');

    const handleChange = (e) => {
        setKonyv({ ...konyv, [e.target.name]: e.target.value });
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        setHiba('');
        try {
            const response = await fetch('http://localhost:3000/books', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    ...konyv,
                    kiadas_ev: konyv.kiadas_ev ? Number(konyv.kiadas_ev) : null,
                    ar: Number(konyv.ar),
                }),
            });
            // A fetch 4xx/5xx válasznál nem dob hibát, ezért ellenőrizni kell
            if (!response.ok) throw new Error(`HTTP hiba: ${response.status}`);
            navigate('/konyvek');
        } catch (err) {
            console.error('Hiba a könyv mentésekor:', err);
            setHiba('Nem sikerült menteni a könyvet.');
        }
    };

    return (
        <div>
            <h2>Új könyv hozzáadása</h2>
            <form onSubmit={handleSubmit}>
                <div>
                    <label htmlFor="cim">Cím:</label>
                    <input type="text" id="cim" name="cim" value={konyv.cim} onChange={handleChange} required />
                </div>
                <div>
                    <label htmlFor="szerzo">Szerző:</label>
                    <input type="text" id="szerzo" name="szerzo" value={konyv.szerzo} onChange={handleChange} required />
                </div>
                <div>
                    <label htmlFor="kiado">Kiadó:</label>
                    <input type="text" id="kiado" name="kiado" value={konyv.kiado} onChange={handleChange} />
                </div>
                <div>
                    <label htmlFor="kiadas_ev">Kiadás éve:</label>
                    <input type="number" id="kiadas_ev" name="kiadas_ev" value={konyv.kiadas_ev} onChange={handleChange} />
                </div>
                <div>
                    <label htmlFor="isbn">ISBN:</label>
                    <input type="text" id="isbn" name="isbn" value={konyv.isbn} onChange={handleChange} />
                </div>
                <div>
                    <label htmlFor="leiras">Leírás:</label>
                    <textarea id="leiras" name="leiras" value={konyv.leiras} onChange={handleChange} />
                </div>
                <div>
                    <label htmlFor="boritokep">Borítókép fájlneve:</label>
                    <input type="text" id="boritokep" name="boritokep" value={konyv.boritokep} onChange={handleChange} />
                </div>
                <div>
                    <label htmlFor="ar">Ár:</label>
                    <input type="number" id="ar" name="ar" value={konyv.ar} onChange={handleChange} required />
                </div>
                <div>
                    <label htmlFor="keszleten">Készleten:</label>
                    <select id="keszleten" name="keszleten" value={konyv.keszleten} onChange={handleChange}>
                        <option value="true">Igen</option>
                        <option value="false">Nem</option>
                    </select>
                </div>
                <button type="submit">Könyv hozzáadása</button>
                {hiba && <p>{hiba}</p>}
            </form>
        </div>
    )
}

export default NewBook;
