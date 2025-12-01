import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:snackr/core/helper/cashe_helper/database.dart';
import 'package:snackr/core/helper/cashe_helper/shared_pref.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  String? id;
  int total = 0;
  Stream? foodStreamCart;
  getthesharedpref() async {
    id = await SharedPreferenceHelpers().getUserId();

    foodStreamCart = await DataBaseMethods().getFoodCart(id!);
    setState(() {});
  }

  void startTimer() {
    Timer(Duration(seconds: 5), () {
      setState(() {});
    });
  }

  @override
  void initState() {
    startTimer();
    getthesharedpref();
    super.initState();
  }

  Widget foodCart() {
    return StreamBuilder(
      stream: foodStreamCart,
      builder: (context, AsyncSnapshot snapshort) {
        return snapshort.hasData
            ? ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: snapshort.data.docs.length,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  DocumentSnapshot ds = snapshort.data.docs[index];

                  total = total + int.parse(ds["Total"]);
                  return Padding(
                    padding: EdgeInsets.all(12),

                    child: Material(
                      borderRadius: BorderRadius.circular(20),

                      elevation: 5,
                      child: Container(
                        margin: EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Container(
                              height: 80,
                              width: 40,
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(child: Text(ds["Quantity"])),
                            ),
                            SizedBox(width: 20),

                            ClipRRect(
                              borderRadius: BorderRadius.circular(60),
                              child: Image.network(
                                ds["Image"],
                                height: 80,
                                width: 80,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 20),
                            Column(
                              children: [
                                Text(
                                  ds["Name"],
                                  style: TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  "\$ " + ds["Total"],
                                  style: TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              )
            : CircularProgressIndicator();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Food Cart",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
      ),
      body: Column(
        children: [
          foodCart(),
          Spacer(),

          Divider(),
          Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Price",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                Text(
                  "\$${total.toString()}",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () async {
              await DataBaseMethods().deleteFromCart(id!).then((value) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: Colors.green.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    content: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white, size: 28),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "Payment Successful!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    duration: Duration(seconds: 3),
                  ),
                );
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black,

                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "Checkout",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
