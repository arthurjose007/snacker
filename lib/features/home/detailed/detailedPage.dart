import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:snackr/core/helper/cashe_helper/app_cashe_helper.dart';
import 'package:snackr/core/helper/cashe_helper/database.dart';
import 'package:snackr/core/utils/config/style/textstyle.dart';

import '../../../core/helper/cashe_helper/shared_pref.dart';

class DetailedScreen extends StatefulWidget {
  String image, name, price, details;
  DetailedScreen({
    super.key,
    required this.image,
    required this.details,
    required this.name,
    required this.price,
  });

  @override
  State<DetailedScreen> createState() => _DetailedScreenState();
}

class _DetailedScreenState extends State<DetailedScreen> {
  int value = 1, total = 0;
  String? id;
  getuserId()async{
    String uid = FirebaseAuth.instance.currentUser!.uid;

    id=uid;
setState(() {

});
if(kDebugMode) {
  print(id);
}
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getuserId();
    total = int.parse(widget.price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_outlined),
          color: Colors.black,
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            widget.image,
            fit: BoxFit.fitHeight,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height / 2.5,
          ),
          SizedBox(height: 15),
          Expanded(
            child: Container(
              // height: MediaQuery.of(context).size.height/2.6,
              // color: Colors.grey,
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Mediterranean",
                            style: AppTextStyle.semiTextStyle,
                          ),
                          Text(widget.name, style: AppTextStyle.headTextStyle),
                        ],
                      ),
                      Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (value > 1) {
                                setState(() {
                                  value--;
                                  total = total - int.parse(widget.price);
                                });
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(Icons.remove, color: Colors.white),
                            ),
                          ),
                          SizedBox(width: 20),
                          Text(
                            value.toString(),
                            style: AppTextStyle.semiTextStyle,
                          ),
                          SizedBox(width: 20),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                value++;
                                total = total + int.parse(widget.price);
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ),
                          SizedBox(width: 20),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      widget.details,
                      style: AppTextStyle.LightTextStyle,
                      maxLines: 3,
                    ),
                  ),
                  SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Row(
                      children: [
                        Text(
                          "Delivery Time",
                          style: AppTextStyle.semiTextStyle,
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.alarm, color: Colors.black45),
                        SizedBox(width: 5),
                        Text("30 min", style: AppTextStyle.semiTextStyle),
                      ],
                    ),
                  ),
                  // Flexible(child: SizedBox(height: 10,)),
                  // Expanded(child: ),
                  // SizedBox(height: 20,),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Total Price",
                                style: AppTextStyle.semiTextStyle,
                              ),
                              Text(
                                "\$${total}",
                                style: AppTextStyle.headTextStyle,
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: ()async{
                          Map<String,dynamic> addfoodtoCart={
                            "Name":widget.name,
                            "Quantity":value.toString(),
                            "Total":total.toString(),
                            "Image":widget.image,
                          };
                          await DataBaseMethods().addFoodToCart(addfoodtoCart, id!);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Food add to the Cart",
                                style: const TextStyle(fontSize: 16.0, color: Colors.black),
                              ),
                            ),
                          );
                        },
                          child: Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.black,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  "Add to Cart",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(width: 20),
                                Container(
                                  color: Colors.grey,
                                  child: Icon(
                                    Icons.shopping_cart_outlined,
                                    color: Colors.white,
                                    size: 29,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
