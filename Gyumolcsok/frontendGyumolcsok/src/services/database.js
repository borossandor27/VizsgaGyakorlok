const baseUrl = 'http://localhost:3000/gyumolcsok';

// Minden kérés ezen a közös függvényen megy keresztül, így a hibakezelés egy helyen van,
// nem kell az egyes műveleteknél megismételni.
// Itt lehet a kérések adatait is módosítani (pl. autentikációs token, logolás).
const keres = async (url, beallitasok = {}) => {
    let response;
    try {
        response = await fetch(url, beallitasok);
    } catch {
        // A fetch csak akkor dob hibát, ha a szerver nem érhető el
        throw new Error('Hiba a szerver elérésekor!');
    }
    // 4xx és 5xx válasznál a fetch nem dob hibát, ezért a response.ok értékét ellenőrizzük
    if (response.status === 404) {
        throw new Error('Nem található a keresett elem!');
    }
    if (!response.ok) {
        throw new Error('Hiba a szerver elérésekor!');
    }
    return response.json();
}

// Az adatokat JSON formátumban küldjük
const jsonBeallitasok = (method, adat) => ({
    method,
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(adat)
});

export const getAllGyumolcs = async () => {
    const data = await keres(baseUrl);
    return data ? data : [];
}
export const getOneGyumolcs = async (id) => {
    const data = await keres(`${baseUrl}/${id}`);
    return data ? data : [];
}
export const createGyumolcs = async (newObject) => {
    return keres(baseUrl, jsonBeallitasok('POST', newObject));
}
export const updateGyumolcs = async (id, newObject) => {
    const data = await keres(`${baseUrl}/${id}`, jsonBeallitasok('PUT', newObject));
    return data ? true : false;
}
export const removeGyumolcs = async (id) => {
    const data = await keres(`${baseUrl}/${id}`, { method: 'DELETE' });
    return data ? true : false;
}
