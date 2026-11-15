import { useEffect, useState } from 'react';
import axios from 'axios';
import BookCard from '../components/BookCard';

const url = "http://localhost:3000/books/";

const Books = () => {
    // A könyvek listájának megjelenítése
    const [books, setBooks] = useState([]);
    const [error, setError] = useState(null);

    useEffect(() => {
        axios.get(url)
            .then((response) => setBooks(response.data))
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
