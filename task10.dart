abstract class User {
  String name;

  User(this.name);

  void displayUser();
}

class Customer extends User {
  Customer(String name) : super(name);

  @override
  void displayUser() {
    print("Customer: $name");
  }
}

class Product {
  String name;
  double price;

  Product(this.name, this.price);

  void displayProduct() {
    print("$name - $price");
  }
}

class Cart {
  List<Product> products = [];

  void addProduct(Product product) {
    products.add(product);
    print("${product.name} added to cart");
  }

  void removeProduct(Product product) {
    products.remove(product);
    print("${product.name} removed from cart");
  }

  double getTotal() {
    double total = 0;

    for (Product product in products) {
      total += product.price;
    }

    return total;
  }

  void displayCart() {
    print("Cart:");

    for (Product product in products) {
      product.displayProduct();
    }

    print("Total: ${getTotal()}");
  }
}

class Order {
  Customer customer;
  List<Product> products;
  double total;

  Order(this.customer, this.products, this.total);

  void displayOrder() {
    print("Order Details:");
    customer.displayUser();

    for (Product product in products) {
      product.displayProduct();
    }

    print("Total: $total");
  }
}

void main() {
  Customer user = Customer("Ahmed");

  Product product1 = Product("Laptop", 1000);
  Product product2 = Product("Mouse", 50);
  Product product3 = Product("Keyboard", 100);

  Cart cart = Cart();

  cart.addProduct(product1);
  cart.addProduct(product2);
  cart.addProduct(product3);

  cart.removeProduct(product2);

  cart.displayCart();

  Order order = Order(
    user,
    cart.products,
    cart.getTotal(),
  );

  print("\nOrder placed successfully!");

  order.displayOrder();
}