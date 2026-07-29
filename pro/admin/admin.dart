import 'dart:io';

List<Map> product = [];
void admin(product) {
  String pass = "0000";
  print("Enter your password ");
  pass = stdin.readLineSync()!;

  if (pass.isEmpty) {
    print("password incorrect");
  } else {
    if (pass == "0000") {
      print("\n*** Welcome, my dear! Let`s keep our store progressing! ***\n");

      print("1-add product");
      print("2-product Update");
      print("3-Delete Product");
      print("4-Show all products");
      print("5-Return to the homepage");

      bool isTrue = true;
      while (isTrue) {
        print(
          "What do you want? Enter the choice from the previous suggenstions",
        );
        String choice = stdin.readLineSync()!;

        switch (choice) {
          case "1":
            print("Enter the name of the product you want to add: ");
            String productName = stdin.readLineSync()!;
            print("Enter the product price");
            int price = int.parse(stdin.readLineSync()!);

            Map<String, dynamic> allProduct = {};

            allProduct["name"] = productName;
            allProduct["price"] = price;
            product.add(allProduct);

            print("The device has been added to the store.");
            break;
          case "2":
            if (product.isEmpty) {
              print("The store is empty");
            } else {
              print("The store now contains: ");
              for (int i = 0; i < product.length; i++) {
                print(
                  " product name: ${product[i]["name"]} \n product price: ${product[i]["price"]}",
                );
                print("==============================");
              }

              print("Enter the product you want to update ");
              String update = stdin.readLineSync()!;

              print("Enter new product and salary ");
              String newUpdate = stdin.readLineSync()!;
              int new_salary = int.parse(stdin.readLineSync()!);

              for (int i = 0; i < product.length; i++) {
                if (product[i]["name"].contains(update)) {
                  product[i]["name"] = newUpdate;
                  product[i]["price"] = new_salary;
                  print("the product has been update");
                }
              }
            }

            break;

          case "3":
            if (product.isEmpty) {
              print("The store is empty");
            } else {
              print("The store now contains: ");
              for (int i = 0; i < product.length; i++) {
                print(
                  " product name: ${product[i]["name"]} \n product price: ${product[i]["price"]}",
                );
                print("==============================");
              }

              print("Enter the product you want to delete");
              String? Pro_delete = stdin.readLineSync();

              for (int i = 0; i < product.length; i++) {
                if (product[i]["name"].contains(Pro_delete)) {
                  product.remove(product[i]);
                  print("done delete");
                } else {}
              }
            }

            break;

          case "4":
            if (product.isEmpty) {
              print("The store is empty ");
            } else {
              print("All products available in the store: ");
              for (int i = 0; i < product.length; i++) {
                print(
                  " product name: ${product[i]["name"]} \n product price: ${product[i]["price"]}",
                );
                print("==============================");
              }
            }

            break;
          case "5":
            print("*** Good Bye ***");
            isTrue = false;
            break;
          default:
            print("incorrect choice");
            break;
        }
      }
    } else {
      print("The password you entered is incorrect.");
    }
  }
}