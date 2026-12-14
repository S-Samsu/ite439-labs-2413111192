class Product {
  //fields
  final String id;
  final String name;
  final double price;
  final int stock;

  //constructor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  String shippingLabel() {
    return price >= 1000 ? 'free shipping' : 'shipping 50 ฿';
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} ฿';

  bool get isInStock => stock > 0;

  String get priceWithVAT => (price * 1.07).toStringAsFixed(2);
}

class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });

  @override
  String shippingLabel() => 'shipping free for all condition';
}

void main() {
  //กำหนด object
  final mouse = Product(id: 'p1', name: 'Dell', price: 500);
  final laptop = Product(id: 'p2', name: 'asus', price: 32900, stock: 5);

  print(mouse.name);
  print(mouse.price);
  print(laptop.price);
  print(mouse.stock);

  //call method toSting()
  print(mouse);
  print(laptop.shippingLabel());

  print(mouse.isInStock);
  print(laptop.priceWithVAT);

  final book = Book(
    id: 'b1',
    name: 'Flutter is Easy',
    price: 450,
    stock: 3,
    author: 'AMP',
  );

  print(book.isInStock);

  final cart = <Product>[mouse, laptop, book];
  for (final item in cart) {
    print('${item.name} -> ${item.shippingLabel()}');
  }
}
