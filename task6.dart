class Product {
  String? name;
  double? price;
  int? quantity;
}

class ShoppingCart {
  List<Product> products = [];

  void addProduct(Product product) {
    products.add(product);
  }

  void removeProduct(Product product) {
    products.remove(product);
  }

  double totalPrice() {
    double total = 0;

    for (Product product in products) {
      total += product.price! * product.quantity!;
    }

    return total;
  }

  void displayCart() {
    for (Product product in products) {
      print("Name: ${product.name}");
      print("Price: ${product.price}");
      print("Quantity: ${product.quantity}");
      print("----------------");
    }

    print("Total: ${totalPrice()}");
  }
}

void main() {
  Product product1 = Product();
  product1.name = "Laptop";
  product1.price = 1000;
  product1.quantity = 2;

  Product product2 = Product();
  product2.name = "Mouse";
  product2.price = 50;
  product2.quantity = 3;

  ShoppingCart cart = ShoppingCart();

  cart.addProduct(product1);
  cart.addProduct(product2);

  cart.displayCart();

  cart.removeProduct(product2);

  print("After removing Mouse:");
  cart.displayCart();
}