# CineTrack

## Structura proiectului

- `CineTrack/` - conține proiectul principal .NET
- `common/` - constante și date comune
- `Database/` - script SQL și resurse pentru baza de date
- `Models/` - clase de model pentru entități (de ex. `Movie`)
- `Resources/` - resurse ale aplicației
- `Services/` - servicii pentru acces la date și logică de business
- `ViewModels/` - entități pentru interfața utilizator
- `Views/` - ecrane și interfețe pentru utilizator

## Schema bazei de date

Baza de date se numește `CineTrackDB` și are următoarele tabele:

1. `Genres`
   - `Id` - cheie primară, `INT AUTO_INCREMENT`
   - `Name` - numele genului, `VARCHAR(100)`

2. `Movies`
   - `Id` - cheie primară, `INT AUTO_INCREMENT`
   - `Title` - titlul filmului, `VARCHAR(255)`
   - `GenreId` - cheie externă către `Genres(Id)`
   - `ReleaseYear` - anul apariției, `INT`

## Interogare SQL exemplu

```sql
SELECT
    m.Id,
    m.Title,
    g.Name AS Genre,
    m.ReleaseYear
FROM Movies m
JOIN Genres g ON m.GenreId = g.Id
ORDER BY m.Title;
```

## Remote GitHub

Repository-ul remote configurat este:

`https://github.com/Eugeniu1276/CineTrack.git`

Adaugă acest link în fișa online Excel acolo unde ai notat tema.
