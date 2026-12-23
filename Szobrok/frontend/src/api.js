const BASE_URL = 'http://localhost:3333/api';

// Közös kérésküldő függvény. Siker esetén { status, data } objektumot ad vissza.
// A fetch 4xx/5xx válasznál nem dob hibát, ezért a response.ok értékét ellenőrizni kell.
// A dobott hiba "response" mezőjében elérhető a státuszkód és a szerver válasza.
async function keres(method, utvonal, body) {
  const beallitasok = { method, signal: AbortSignal.timeout(8000) };

  if (body instanceof FormData) {
    // Fájlfeltöltésnél a Content-Type fejlécet a böngésző állítja be
    beallitasok.body = body;
  } else if (body !== undefined) {
    beallitasok.headers = { 'Content-Type': 'application/json' };
    beallitasok.body = JSON.stringify(body);
  }

  const response = await fetch(BASE_URL + utvonal, beallitasok);
  // Ha a válasz törzse nem JSON, akkor null lesz az adat
  const data = await response.json().catch(() => null);
  const valasz = { status: response.status, data };

  if (!response.ok) {
    const hiba = new Error(`HTTP hiba: ${response.status}`);
    hiba.response = valasz;
    throw hiba;
  }
  return valasz;
}

const api = {
  get: (utvonal) => keres('GET', utvonal),
  post: (utvonal, body) => keres('POST', utvonal, body),
  patch: (utvonal, body) => keres('PATCH', utvonal, body),
  delete: (utvonal) => keres('DELETE', utvonal),
};

export default api;
