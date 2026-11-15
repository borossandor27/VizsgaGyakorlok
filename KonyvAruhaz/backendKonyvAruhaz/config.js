// A JWT aláírásához használt titkos kulcs.
// Éles környezetben mindig a JWT_SECRET környezeti változóból jöjjön;
// az alapértelmezett érték csak a helyi gyakorláshoz való.
export const SECRET = process.env.JWT_SECRET || 'titkos_jelszo';
