import 'package:ecommerce_app/models/shoe.dart';
import 'package:flutter/material.dart';

class Cart extends ChangeNotifier {
  // list of shoe for sales
  List<Shoe> shoeShop = [
    Shoe(
      name: "AirJordan",
      price: "450",
      imagePath: "lib/images/shoes.jpg",
      description:
          "Advanced Comfort Technologies. When it comes to comfort, Nike excels with its state-of-the-art technologies",
    ),
    Shoe(
      name: "AirJordan",
      price: "450",
      imagePath: "lib/images/shoes.jpg",
      description:
          "Advanced Comfort Technologies. When it comes to comfort, Nike excels with its state-of-the-art technologies",
    ),
    Shoe(
      name: "AirJordan",
      price: "450",
      imagePath: "lib/images/shoes.jpg",
      description:
          "Advanced Comfort Technologies. When it comes to comfort, Nike excels with its state-of-the-art technologies",
    ),
    Shoe(
      name: "AirJordan",
      price: "450",
      imagePath: "lib/images/shoes.jpg",
      description:
          "Advanced Comfort Technologies. When it comes to comfort, Nike excels with its state-of-the-art technologies",
    ),
  ];

  // list of shoe in user cart

  List<Shoe> userCart = [];

  // get the list of shoe for sales

  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get the list of shoe from usercart
  List<Shoe> getUserCart() {
    return userCart;
  }

  //add shoe in usercart

  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  //delete shoe from cart

  void removeShoeFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
