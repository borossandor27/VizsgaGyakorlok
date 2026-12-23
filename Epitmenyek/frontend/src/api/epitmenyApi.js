// src/api/epitmenyApi.js
// Fetch-alapú API kliens az Express backendhez

const BASE_URL = 'http://localhost:3001/api';

/**
 * Közös kérésküldő függvény.
 * A fetch 4xx/5xx válasznál nem dob hibát, ezért a response.ok értékét ellenőrizni kell.
 * A dobott hiba "response" mezőjében elérhető a státuszkód és a szerver válasza.
 */
async function keres(utvonal, beallitasok = {}) {
  const response = await fetch(BASE_URL + utvonal, {
    headers: { 'Content-Type': 'application/json' },
    signal: AbortSignal.timeout(8000),
    ...beallitasok,
  });
  // Ha a válasz törzse nem JSON, akkor null lesz az adat
  const data = await response.json().catch(() => null);
  if (!response.ok) {
    const hiba = new Error(`HTTP hiba: ${response.status}`);
    hiba.response = { status: response.status, data };
    throw hiba;
  }
  return data;
}

// ---- Építmények ----

/** Összes építmény lekérése; opcionális szűrők: { tipus, nev } */
export async function getEpitmenyek(szurok = {}) {
  const params = new URLSearchParams();
  if (szurok.tipus) params.append('tipus', szurok.tipus);
  if (szurok.nev)   params.append('nev', szurok.nev);
  return keres(`/epitmenyek?${params}`);
}

/** Egy építmény részletei azonosító alapján */
export async function getEpitmeny(azon) {
  return keres(`/epitmenyek/${azon}`);
}

/** Új építmény rögzítése */
export async function postEpitmeny(epitmeny) {
  return keres('/epitmenyek', {
    method: 'POST',
    body: JSON.stringify(epitmeny),
  });
}

/** Építmény törlése azonosító alapján */
export async function deleteEpitmeny(azon) {
  return keres(`/epitmenyek/${azon}`, { method: 'DELETE' });
}

// ---- Települések ----

/** Összes település lekérése (legördülőhöz) */
export async function getTelepulesek() {
  return keres('/telepulesek');
}
