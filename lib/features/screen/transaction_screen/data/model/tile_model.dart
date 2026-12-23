class TileModel{
  final int id;
  final String title;
  final double price;

  const TileModel({
    required this.id,
   required this.title,
   required this.price
});
}

//Dummies
final List<TileModel> dummyTileData1 = [
  TileModel(id: 1, title: 'Kim Kardashian', price: 26000.00),
  TileModel(id: 2, title: 'Lionel Messi', price: 40000.00),
];
final List<TileModel> dummyTileData2 = [
  TileModel(id: 11, title: 'Elon Musk', price: 25000.00),
  TileModel(id: 12, title: 'Jeff Bezos', price: 18000.75),
  TileModel(id: 13, title: 'Taylor Swift', price: 22000.00),
  TileModel(id: 14, title: 'Bill Gates', price: 30000.50),
  TileModel(id: 15, title: 'Rihanna', price: 19500.99),
  TileModel(id: 16, title: 'LeBron James', price: 27500.25),
  TileModel(id: 17, title: 'Oprah Winfrey', price: 32000.00),
  TileModel(id: 18, title: 'Drake', price: 21000.10),
  TileModel(id: 19, title: 'Kim Kardashian', price: 26000.00),
  TileModel(id: 20, title: 'Lionel Messi', price: 40000.00),
];