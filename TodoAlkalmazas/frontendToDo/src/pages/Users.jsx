import { useEffect, useState } from 'react';
import axios from 'axios';

export default function Users() {
    const [data, setData] = useState([]);
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        const axiosData = async () => {
            try {
                const response = await axios.get('http://localhost:3000/users'); // API endpoint
                setData(response.data);
                setLoading(false);
            } catch (error) {
                console.error('Error fetching data:', error);
                setLoading(false);
            }
            
        }
        axiosData();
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
