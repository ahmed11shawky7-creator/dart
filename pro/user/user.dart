import 'dart:io';

List<Map> product = [];

void user(product) {
  print("              **** Welcome to our stor, dear costomer ****");

  if (product.isEmpty) {
    print("The store is empty now, Please try again next time.");
  } else {
    print("All products available in the store: ");
    for (int i = 0; i < product.length; i++) {
      print(
        " product name: ${product[i]["name"]} \n product price: ${product[i]["price"]}",
      );
      print("==============================\n");
    }
  }

  List<Map> cart = [];
  // Map p_cart = {};

  bool istrue = true;
  while (istrue) {
    print("1-show store");
    print("2-Add to cart");
    print("3-show cart");
    print("4-order confirmation");
    print("5-Exit");
    print("==============================");

    stdout.write("Enter the choice: ");
    String choice = stdin.readLineSync()!;

    switch (choice) {
      case "1":
        if (product.isEmpty) {
          print("The store is empty now, Please try again next time.");
        } else {
          print("All products available in the store: ");
          for (int i = 0; i < product.length; i++) {
            print(
              " product name: ${product[i]["name"]} \n product price: ${product[i]["price"]}",
            );
            print("==============================\n");
          }
        }
        break;
      case "2":
        print("What product do you want to add to the cart ?");

        String add_cart = stdin.readLineSync()!;

        for (int i = 0; i < product.length; i++) {
          if (product[i]["name"].contains(add_cart)) {
            cart.add(product[i]);
            product.remove(product[i]);
            print("The product has been added to the cart.");
            break;
          } else {}
        }

        break;

      case "3":
        if (cart.isEmpty) {
          print("The cart is empty ");
        } else {
          print("All products available in the store: ");
          for (int i = 0; i < cart.length; i++) {
            print(
              " product name: ${cart[i]["name"]} \n product price: ${cart[i]["price"]}",
            );
            print("==============================");
          }
        }
        break;

      case "4":
        if (cart.isEmpty) {
          print("The cart is empty ");
        } else {
          print("Do you want to remove a product from the cart: (yes/no)");
          String reply = stdin.readLineSync()!;
          if (reply == "yes" || reply == "YES") {
            print("Enter the product you want to delete: ");
            String delete = stdin.readLineSync()!;

            for (int i = 0; i < cart.length; i++) {
              if (cart[i]["name"].contains(delete)) {
                product.add(cart[i]);

                cart.remove(cart[i]);

                print("Done delete.");
                break;
              } else {}
            }
          } else if (reply == "no" || reply == "NO") {
            print(
              "Now, if you want to complete the purchase process; (yes or no).",
            );
            String reply2 = stdin.readLineSync()!;
            if (reply2 == "yes" || reply2 == "YES") {
              print("the order has been confirmed and will arrive in 48 hours");
            } else {
              print(
                "Thank you , we would like you to return to our store as soon as possible",
              );
              for (int i = 0; i < cart.length; i++) {
                product.add(cart[i]);
                cart.remove(cart[i]);
              }
            }
          } else {
            print("Enter yes or no ");
          }
        }
        break;
      case "5":
        print("Thank you");
        istrue = false;
        break;
      default:
        print("incorrect choice");
        break;
    }
  }
}