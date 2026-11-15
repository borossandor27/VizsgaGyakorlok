import { useNavigate } from 'react-router-dom';

// A könyv kártya komponens, amely megjeleníti a könyv adatait és egy gombot a részletekhez
const BookCard = ({ book }) => {
    const navigate = useNavigate();

    return (
        <div className="book-card">
            {/* A public mappa tartalma a gyökérből érhető el, ezért a / kezdetű út
                minden oldalon működik (a relatív ./../ út az aloldalakon nem) */}
            <img
                src={`/boritokepek/${book.boritokep}`}
                alt={book.cim}
                style={{ width: '200px', height: '300px' }}
            />
            <h3>{book.cim}</h3>
            <p>Szerző: {book.szerzo}</p>
            <p>Kiadás éve: {book.kiadas_ev}</p>
            <p>Ár: {Number(book.ar).toLocaleString('hu-HU', { maximumFractionDigits: 0 })} Ft</p>
            <button onClick={() => navigate(`/konyvek/${book.konyv_id}`)}>Részletek</button>
        </div>
    );
}

export default BookCard;
