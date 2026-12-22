# bor_db – Adatbázis dokumentáció

A `bor_db` adatbázis magyarországi pincészeteket tart nyilván, településekhez, borvidékekhez és vármegyékhez rendelve.

## `megye` tábla

| Mező | Típus | Leírás |
|------|-------|--------|
| id | INT, PK | a vármegye azonosítója |
| nev | VARCHAR(100) | a vármegye neve |

## `telepules` tábla

| Mező | Típus | Leírás |
|------|-------|--------|
| id | INT, PK | a település azonosítója |
| nev | VARCHAR(100) | a település neve |
| megye_id | INT, FK | hivatkozás a `megye.id` mezőre |
| borvidek | VARCHAR(100) | a borvidék neve |

## `pinceszet` tábla

| Mező | Típus | Leírás |
|------|-------|--------|
| azon | INT, PK | a pincészet azonosítója |
| nev | VARCHAR(150) | a pincészet neve |
| tipus | VARCHAR(50) | családi, nagybirtok, kastélypince vagy szövetkezeti |
| alapitas_eve | INT | az alapítás éve |
| telepules_id | INT, FK | hivatkozás a `telepules.id` mezőre |
| URL | VARCHAR(500) | képlink; üres szöveg, ha nincs kép |

## Kapcsolatok

`megye` (1) – (N) `telepules` (1) – (N) `pinceszet`

## Megjegyzések

- Az `azon` = 1…10 pincészetekhez a `kepek/1.jpg` … `kepek/10.jpg` képek tartoznak.
- Eger és Etyek két-két azonosítóval szerepel a `telepules` táblában, ezért településnév szerinti összesítésnél a nevet kell használni, nem az azonosítót.
