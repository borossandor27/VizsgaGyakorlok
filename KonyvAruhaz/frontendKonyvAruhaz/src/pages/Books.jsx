import { useEffect, useState } from 'react';
import BookCard from '../components/BookCard';

const url = "http://localhost:3000/books/";

const Books = () => {
    // A könyvek listájának megjelenítése
    const [books, setBooks] = useState([]);
    const [error, setError] = useState(null);

    useEffect(() => {
        fetch(url)
            .then((response) => {
                if (!response.ok) throw new Error(`HTTP hiba: ${response.status}`);
                return response.json();
            })
            .then((data) => setBooks(data))
            .catch((err) => {
                console.error('Hiba a könyvek betöltésekor:', err);
                setError('Nem sikerült betölteni a könyveket.');
            });
    }, []);

    return (
        <div>
            <h2>Könyvek</h2>
            <p>Itt található a könyvek listája.</p>
            {error && <p>{error}</p>}
            <div className="books-list">
                {books.map((book) => (
                    <BookCard key={book.konyv_id} book={book} />
                ))}
            </div>
        </div>
    );
}

export default Books;
