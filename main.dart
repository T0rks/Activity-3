import 'dart:io';

class Product {
  String name;
  double price;
  int quantity;

  Product(this.name, this.price, this.quantity);
}

void main() {
  List<Product> inventory = [];

  while (true) {
    print("\n1. Add Product");
    print("2. View Products");
    print("3. Sell Product");
    print("4. Exit");
    stdout.write("Enter choice: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addProduct(inventory);
        break;

      case '2':
        viewProducts(inventory);
        break;

      case '3':
        sellProduct(inventory);
        break;

      case '4':
        print("Exiting program...");
        return;

      default:
        print("Invalid choice. Please try again.");
    }
  }
}

void addProduct(List<Product> inventory) {
  stdout.write("Enter product name: ");
  String? name = stdin.readLineSync();

  stdout.write("Enter price: ");
  double price = double.parse(stdin.readLineSync()!);

  stdout.write("Enter quantity: ");
  int quantity = int.parse(stdin.readLineSync()!);

  inventory.add(Product(name!, price, quantity));
  print("Product added successfully.");
}

void viewProducts(List<Product> inventory) {
  if (inventory.isEmpty) {
    print("No products available.");
    return;
  }

  print("\n--- Product List ---");
  for (int i = 0; i < inventory.length; i++) {
    print(
        "${i + 1}. ${inventory[i].name} | Price: ${inventory[i].price} | Quantity: ${inventory[i].quantity}");
  }
}

void sellProduct(List<Product> inventory) {
  if (inventory.isEmpty) {
    print("No products available to sell.");
    return;
  }

  viewProducts(inventory);

  stdout.write("Enter product number to sell: ");
  int index = int.parse(stdin.readLineSync()!) - 1;

  if (index < 0 || index >= inventory.length) {
    print("Invalid product selection.");
    return;
  }

  stdout.write("Enter quantity to sell: ");
  int sellQty = int.parse(stdin.readLineSync()!);

  if (sellQty <= inventory[index].quantity) {
    inventory[index].quantity -= sellQty;
    print("Product sold successfully.");
  } else {
    print("Insufficient stock. Available quantity: ${inventory[index].quantity}");
  }
}
