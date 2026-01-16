import 'package:ecommerce_app/models/shoe.dart';
import 'package:flutter/material.dart';

class ShoeTile extends StatelessWidget {
  Shoe shoe;
  void Function()? onTab;
  ShoeTile({super.key, required this.shoe, required this.onTab});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(left: 25),
      decoration: BoxDecoration(color: Colors.grey[200]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 35),
            child: Image.asset(
              shoe.imagePath,
              color: Colors.grey[200],
              colorBlendMode: BlendMode.multiply,
            ),
          ),

          //description
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(shoe.description),
          ),
          const SizedBox(height: 10),

          //row (name  + button)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shoe.name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  Text("\$" + shoe.price),
                ],
              ),
              GestureDetector(
                onTap: onTab,
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                  child: Icon(Icons.add, color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
