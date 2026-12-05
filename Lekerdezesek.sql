//Műfaj alapú keresés
SELECT a.angol_cim, a.ertekeles, a.tipus
FROM anime_adatlap a
JOIN anime_cimke ac ON a.id = ac.anime_id
JOIN cimke_lista c ON ac.cimke_id = c.id
WHERE c.cimke_nev = 'Action' AND a.lathatosag = 1
ORDER BY a.ertekeles DESC;

//Források lekérdezése egy adott anime részhez
SELECT r.sorrend, r.resz, ft.nev AS szerver, fe.link
FROM reszek r
JOIN forras_elem fe ON r.id = fe.resz_id
JOIN forras_tipus ft ON fe.forras_id = ft.id
WHERE r.anime_id = 1 AND r.lathatosag = 1
ORDER BY r.sorrend ASC;

//Legutóbb megtekintett anime-ok lekérdezése egy adott profilhoz
SELECT a.angol_cim, r.resz, e.megnezve
FROM elozmeny e
JOIN anime_adatlap a ON e.anime_id = a.id
JOIN reszek r ON e.resz_id = r.id
WHERE e.profil_id = 11
ORDER BY e.megnezve DESC
LIMIT 5;

//Keresés cím alapján
SELECT id, angol_cim, japan_cim, ertekeles
FROM anime_adatlap
WHERE (angol_cim LIKE '%Attack%' OR japan_cim LIKE '%Shingeki%')
  AND tipus = 'TV'
  AND lathatosag = 1
ORDER BY megjelenes DESC;