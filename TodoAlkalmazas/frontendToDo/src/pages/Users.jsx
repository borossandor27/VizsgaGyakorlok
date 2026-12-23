import { useEffect, useState } from 'react';

export default function Users() {
    const [data, setData] = useState([]);
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        const fetchData = async () => {
            try {
                const response = await fetch('http://localhost:3000/users'); // API endpoint
                if (!response.ok) throw new Error(`HTTP hiba: ${response.status}`);
                setData(await response.json());
                setLoading(false);
            } catch (error) {
                console.error('Error fetching data:', error);
                setLoading(false);
            }
            
        }
        fetchData();
    }, []);

    return (
        <div>
            <h1>Felhasználók</h1>
            {loading ? (
                <p>Betöltés...</p>
            ) : data.length === 0 ? (
                <p>Nincs megjeleníthető felhasználó.</p>
            ) : (
                data.map(user => (
                    <div key={user.user_id}>
                        <h2>{user.name}</h2>
                        <p>{user.email}</p>
                        <p>Születésnap: {new Date(user.birthday).toLocaleDateString()}</p>
                    </div>
                ))
            )}
        </div>
    );
}
