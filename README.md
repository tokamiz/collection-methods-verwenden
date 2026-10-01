# Collection Methods verwenden

## Buchhandlungs-Datenbank: Grundlegende Collection Properties

Du entwickelst eine App für eine kleine Buchhandlung. Deine Aufgabe ist es, die Buchsammlung mithilfe von **Collection Properties** zu analysieren.

**Gegeben sind folgende Listen:**
```dart
List<String> bookTitles = ['Der Alchemist', 'Clean Code', 'Flutter Handbuch'];
List<double> prices = [12.99, 45.90, 35.50];
List<String> categories = ['roman', 'technik', 'technik'];
```


- Ermittle die Anzahl der Bücher in der Liste.
Speichere das Ergebnis in einer Variable `bookCount` und gib eine entsprechende Nachricht aus.


- Ermittle das erste und letzte Buch aus der Liste.
Gib beide Buchtitel mit einer aussagekräftigen Nachricht aus.


- Überprüfe, ob das Buch "Clean Code" in der Liste vorhanden ist.
Gib eine entsprechende Nachricht aus: "Clean Code ist verfügbar" oder "Clean Code ist nicht verfügbar".


## Playlist-Manager: Elemente hinzufügen und entfernen

Du erstellst einen Playlist-Manager für eine Musik-App. Verwende die **add/remove-Methoden**, um die Playlist zu verwalten.

**Starte mit dieser Playlist:**
```dart
List<String> playlist = ['Song A', 'Song B', 'Song C'];
```


- Füge zwei neue Songs hinzu: "Song D" und "Song E".
Gib nach jedem Hinzufügen die aktuelle Playlist-Länge aus.


- Füge eine ganze Liste neuer Songs hinzu: ['Song F', 'Song G', 'Song H'].
Gib die vollständige Playlist aus.


- Entferne "Song B" aus der Playlist.
Entferne dann das Song an Index 2.
Gib die finale Playlist aus.


## Tag-System: String-Operationen mit join

Du entwickelst ein Tag-System für einen Blog. Verwende die **join-Methode**, um Tags in verschiedenen Formaten darzustellen.

**Gegeben ist diese Tag-Liste:**
```dart
List<String> blogTags = ['dart', 'programming', 'tutorial', 'mobile'];
```


- Erstelle mit `join(', ')` eine kommagetrennte Tag-Liste für die Anzeige.
Gib sie aus: "Tags: dart, programming, tutorial, mobile"


- Erstelle Hashtags für Social Media mit `join(' #')`.
Das Ergebnis soll so aussehen: "#dart #programming #tutorial #mobile"


- Erstelle eine URL-freundliche Version mit `join('-')` für SEO-Links.
Beispiel: "dart-programming-tutorial-mobile"


## Produktkatalog: map() für Transformationen

Du arbeitest an einem Online-Shop und musst **Produktdaten transformieren** mit der `map()`-Methode.

**Starte mit diesen Daten:**
```dart
List<String> productNames = ['laptop', 'maus', 'tastatur'];
List<double> prices = [899.99, 25.50, 75.00];
```


- Wandle alle Produktnamen mit `map()` in Großbuchstaben um.
Speichere das Ergebnis in `upperCaseNames` und gib es aus.


- Erstelle mit `map()` formatierte Preisangaben aus der Preisliste.
Jeder Preis soll das Format "XX.XX€" haben (mit genau 2 Nachkommastellen).


- Kombiniere Produktnamen und Preise mit `map()` zu einer Beschreibung.
Beispiel: "LAPTOP: 899.99€"


## Bewertungssystem: where() zum Filtern

Du entwickelst ein Bewertungssystem und musst **Daten filtern** mit der `where()`-Methode.

**Gegeben sind diese Bewertungen:**
```dart
List<double> ratings = [4.5, 2.1, 4.8, 3.2, 4.9, 1.8, 4.0];
List<String> reviewTexts = ['Sehr gut', 'Schlecht', 'Perfekt', 'Okay', 'Fantastisch', 'Furchtbar', 'Gut'];
```


- Filtere mit `where()` alle Bewertungen heraus, die 4.0 oder höher sind.
Speichere sie in `highRatings` und gib die Anzahl aus.


- Filtere alle Bewertungen unter 3.0 heraus und speichere sie in `lowRatings`.
Gib sowohl die Bewertungen als auch ihre Anzahl aus.


- Verwende mehrere Bedingungen: Filtere Bewertungen zwischen 3.0 und 4.0 (inklusive).
Speichere sie in `mediumRatings`.


## Statistik-Rechner: reduce() für Aggregationen

Du erstellst einen **Statistik-Rechner** für Spielergebnisse mit der `reduce()`-Methode.

**Diese Spielpunkte sind gegeben:**
```dart
List<int> gameScores = [85, 92, 78, 95, 88, 91];
```


- Berechne mit `reduce()` die Gesamtpunktzahl aller Spiele.
Gib das Ergebnis aus: "Gesamtpunkte: XXX"


- Finde mit `reduce()` die höchste Punktzahl.
Vergleiche dabei jedes Element mit dem bisher höchsten Wert.


- Finde die niedrigste Punktzahl mit `reduce()`.
Berechne dann den Durchschnitt: Gesamtpunkte geteilt durch Anzahl der Spiele.


## E-Commerce Pipeline: Verkettung von Collection Methods

Du entwickelst eine **E-Commerce-Suchfunktion** und musst mehrere Collection Methods miteinander verketten.

**Diese Produktdaten sind verfügbar:**
```dart
List<String> allProducts = ['laptop gaming', 'maus wireless', 'laptop office', 'tastatur mechanical', 'monitor 4k', 'laptop student'];
List<double> productPrices = [1299.99, 45.90, 799.99, 125.00, 399.99, 599.99];
```


- Filtere alle Produkte, die das Wort "laptop" enthalten.
Wandle diese dann in Großbuchstaben um.
Verbinde sie mit " | " zu einem String und gib das Ergebnis aus.


- Finde alle Produkte unter 500€.
Transformiere sie zu folgendem Format: "PRODUKTNAME (PREIS€)"
Beispiel: "MAUS WIRELESS (45.90€)"


- Erstelle eine Werbe-Nachricht:
- Filtere Luxus-Produkte (über 1000€)
- Wandle sie in Großbuchstaben um
- Verbinde sie mit " • "
- Setze "PREMIUM: " davor


## Daten-Dashboard: Komplexe Collection-Operationen

Du erstellst ein **Daten-Dashboard** für einen Online-Shop und musst verschiedene Collection Methods kombinieren.

**Diese Verkaufsdaten sind gegeben:**
```dart
List<String> customerNames = ['Anna', 'Ben', 'Clara', 'David', 'Eva'];
List<double> orderValues = [89.99, 234.50, 45.90, 156.75, 78.20];
List<String> categories = ['elektronik', 'kleidung', 'bücher', 'elektronik', 'bücher'];
```


- Berechne den Gesamtumsatz mit `reduce()`.
Berechne den Durchschnittsumsatz.
Finde den höchsten und niedrigsten Bestellwert.


- Erstelle eine VIP-Kundenliste: Finde alle Kunden mit Bestellwerten über 100€.
Du musst die Bestellwerte filtern und die entsprechenden Kundennamen ermitteln.
Gib sie als kommagetrennten String aus.


- Erstelle eine Kategorie-Übersicht:
- Erstelle für jede eindeutige Kategorie eine Zeile
- Format: "KATEGORIE: X Bestellungen"
- Verwende Collection Methods und String-Operationen

### die Lösung ist in der Datei 'collection.dart'

## Abgabe

Pushe deine Lösung in dieses Repository und warte auf Feedback im Feedback PR.
