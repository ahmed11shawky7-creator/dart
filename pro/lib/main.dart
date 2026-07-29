import 'dart:io';

import '../admin/admin.dart';
import '../user/user.dart';

void main() {
  print("\n*** Welcome to the electrical products sales center ***\n");

  List<Map> The_Stor = [];

  bool isTrue = true;
  while (isTrue) {
    print("Are you the admin or a user? ");
    String permission = stdin.readLineSync()!;

    if (permission.isEmpty) {
      print("Please enter the answer");
    } else {
      if (permission == "admin" || permission == "ADMIN") {
        admin(The_Stor);
      } else if (permission == "user" || permission == "USER") {
        user(The_Stor);
      } else {
        print("Are you joking here");
      }
    }
  }
}