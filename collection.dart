void main() {
  List<Function> collectionFunctions = [
    getBooksDb,
    getPlaylistManager,
    getStringOperations,
    getProductCatalogue,
    getRatingSystem,
    getStatisticsCalculator,
    getCommercePipeline,
    getDataDashboard,
  ];
  collectionFunctions.forEach((func) {
    print('');
    func();
    print('__________________________________________');
    print('');
  });
}

void getBooksDb() {
  print(
    '###### Buchhandlungs-Datenbank: Grundlegende Collection Properties ######',
  );
  print('');
  List<String> bookTitles = ['Der Alchemist', 'Clean Code', 'Flutter Handbuch'];
  List<double> prices = [12.99, 45.90, 35.50];
  List<String> categories = ['roman', 'technik', 'technik'];

  int bookCount = bookTitles.length;
  print('Anzahl der Bücher: $bookCount');
  print('');
  print(
    "Das erste Buch in 'bookTitles': \nTitel - '${bookTitles.first}', Preis - ${prices.first}, Kategorie - ${categories.first}",
  );
  print('');
  print(
    "Das letzte Buch in 'bookTitles': \nTitel - '${bookTitles.last}', Preis - ${prices.last}, Kategorie - ${categories.last}",
  );
  print('');
  if (bookTitles.contains('Clean Code')) {
    print('"Clean Code" ist verfügbar');
  } else {
    print('"Clean Code" ist nicht verfügbar');
  }
}

void getPlaylistManager() {
  print('###### Playlist-Manager: Elemente hinzufügen und entfernen ######');
  print('');
  List<String> playlist = ['Song A', 'Song B', 'Song C'];
  playlist.add('Song D');
  print('Die aktuelle Länge der Playlist: ${playlist.length}');
  playlist.add('Song E');
  print('Die aktuelle Länge der Playlist: ${playlist.length}');
  print('');
  playlist.addAll(['Song F', 'Song G', 'Song H']);
  print('Playlist enthält jetzt ${playlist.length} Songs');
  playlist.forEach((song) => print("'$song'"));
  print('');
  playlist.removeAt(2);
  print('Nach Entfernen des Elements an Index 2:');
  playlist.forEach((song) => print("'$song'"));
}

void getStringOperations() {
  print('###### Tag-System: String-Operationen mit join ######');
  print('');
  List<String> blogTags = ['dart', 'programming', 'tutorial', 'mobile'];
  String tagsString = blogTags.join(', ');
  print('Tags: $tagsString');
  print('');
  String tagsWithHash = '#' + blogTags.join(' #');
  print(tagsWithHash);
  print('');
  String tagsWithHyphen = blogTags.join('-');
  print(tagsWithHyphen);
}

void getProductCatalogue() {
  print('###### Produktkatalog: map() für Transformationen ######');
  print('');
  List<String> productNames = ['laptop', 'maus', 'tastatur'];
  List<double> prices = [899.99, 25.50, 75.00];

  List<String> upperCaseNames = productNames
      .map((name) => name.toUpperCase())
      .toList();
  upperCaseNames.map((product) => print(product)).toList();
  print('');
  prices.map((price) => print('${price.toStringAsFixed(2)}€')).toList();
  print('');
  List<String> products = upperCaseNames
      .map(
        (name) =>
            '$name: ${prices[upperCaseNames.indexOf(name)].toStringAsFixed(2)}€',
      )
      .toList();
  products.map((product) => print(product)).toList();
}

void getRatingSystem() {
  print('###### Bewertungssystem: where() zum Filtern ######');
  print('');
  List<double> ratings = [4.5, 2.1, 4.8, 3.2, 4.9, 1.8, 4.0];
  List<String> reviewTexts = [
    'Sehr gut',
    'Schlecht',
    'Perfekt',
    'Okay',
    'Fantastisch',
    'Furchtbar',
    'Gut',
  ];

  List<double> highRatings = ratings.where((rating) => rating > 4.0).toList();
  print('Bewertungen über 4.0 in der Liste "ratings": ${highRatings.length}');
  print('');
  List<double> lowRatings = ratings.where((rating) => rating < 3.0).toList();
  print('Bewertungen unter 3.0 in der Liste "ratings": ${lowRatings.length}');
  print('');
  List<double> mediumRatings = ratings
      .where((rating) => rating >= 3.0 && rating <= 4.0)
      .toList();
  print(
    'Bewertungen zwischen 3.0 und 4.0 in der Liste "ratings": ${mediumRatings.length}',
  );
  print('');
}

void getStatisticsCalculator() {
  print('###### Statistik-Rechner: reduce() für Aggregationen ######');
  print('');
  List<int> gameScores = [85, 92, 78, 95, 88, 91];

  int totalScore = gameScores.reduce((a, b) => a + b);
  print('Gesamtpunkte: $totalScore');
  print('');
  int highestScore = gameScores.reduce((a, b) => a > b ? a : b);
  print('Höchste Punktzahl: $highestScore');
  print('');
  int lowestScore = gameScores.reduce((a, b) => a < b ? a : b);
  print('Niedrigste Punktzahl: $lowestScore');
  print('');
  int averageScore = gameScores.reduce((a, b) => a + b) ~/ gameScores.length;
  print('Durchschnittliche Punktzahl: $averageScore');
  print('');
}

void getCommercePipeline() {
  print('###### E-Commerce Pipeline: Verkettung von Collection Methods ######');
  print('');
  List<String> allProducts = [
    'laptop gaming',
    'maus wireless',
    'laptop office',
    'tastatur mechanical',
    'monitor 4k',
    'laptop student',
  ];
  List<double> productPrices = [1299.99, 45.90, 799.99, 125.00, 399.99, 599.99];

  String allProductsString = allProducts
      .where((product) => product.contains('laptop'))
      .map((product) => product.toUpperCase())
      .join(' | ');
  print('Laptops in der Liste "allProducts": $allProductsString');
  print('');
  allProducts
      .where((product) => productPrices[allProducts.indexOf(product)] < 500.00)
      .map(
        (product) => print(
          product.toUpperCase() +
              ' (' +
              productPrices[allProducts.indexOf(product)].toStringAsFixed(2) +
              '€)',
        ),
      )
      .toList();
  print('');
  String advertisement =
      'PREMIUM: ' +
      allProducts
          .where(
            (product) => productPrices[allProducts.indexOf(product)] > 1000.00,
          )
          .map((product) => product.toUpperCase())
          .toList()
          .join(' . ');
  print('$advertisement');
}

void getDataDashboard() {
  print('###### Daten-Dashboard: Komplexe Collection-Operationen ######');
  print('');
  List<String> customerNames = ['Anna', 'Ben', 'Clara', 'David', 'Eva'];
  List<double> orderValues = [89.99, 234.50, 45.90, 156.75, 78.20];
  List<String> categories = [
    'elektronik',
    'kleidung',
    'bücher',
    'elektronik',
    'bücher',
  ];

  double averageOrderValue =
      orderValues.reduce((a, b) => a + b) / orderValues.length;
  double heighestOrderValue = orderValues.reduce((a, b) => a > b ? a : b);
  double lowestOrderValue = orderValues.reduce((a, b) => a < b ? a : b);
  print(
    'Durchschnittlicher Bestellwert: ${averageOrderValue.toStringAsFixed(2)}€',
  );
  print('Höchster Bestellwert: ${heighestOrderValue.toStringAsFixed(2)}€');
  print('Niedrigster Bestellwert: ${lowestOrderValue.toStringAsFixed(2)}€');
  print('');
  orderValues
      .where((value) => value > 100.00)
      .map(
        (value) => print(
          customerNames[orderValues.indexOf(value)] +
              ': ' +
              value.toStringAsFixed(2) +
              '€',
        ),
      )
      .toList();
  print('');
  categories.toSet().forEach(
    (category) => print(
      '${category.toUpperCase()}: ${categories.where((cat) => cat == category).length} Bestellungen',
    ),
  );
  print('');
}
