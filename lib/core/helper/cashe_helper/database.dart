import 'package:cloud_firestore/cloud_firestore.dart';

class DataBaseMethods {
  Future addUserDetail(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection('user')
        .doc(id)
        .set(userInfoMap);
  }

  UpdateUserwallet(String id, String amount) async {
    return await FirebaseFirestore.instance
        .collection('user')
        .doc(id)
        .update({'Wallet': amount});
  }

Future addFoodItem(Map<String,dynamic> userInfoMap,String name)async{
    return await FirebaseFirestore.instance.collection(name).add(userInfoMap);
}

Future<Stream<QuerySnapshot>> getFoodItem(String name) async{
    return await FirebaseFirestore.instance.collection(name).snapshots();
}

  Future addFoodToCart(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection('user')
        .doc(id).collection("Cart")
        .add(userInfoMap);
  }
 Future getFoodCart( String id) async {
    return await FirebaseFirestore.instance
        .collection('user')
        .doc(id).collection("Cart")
        .snapshots();
  }
  Future deleteFromCart( String id) async {
    FirebaseFirestore.instance
        .collection('user')
        .doc(id)
        .collection('Cart')
        .get()
        .then((querySnapshot) {
      for (var doc in querySnapshot.docs) {
        print(doc.id); // You get the document ID here
      }
    });
  //   final cartCollection = FirebaseFirestore.instance
  //       .collection('user')
  //       .doc(id)
  //       .collection('Cart');
  //
  //   final snapshot = await cartCollection.get();
  //
  //   for (var doc in snapshot.docs) {
  //     await cartCollection.doc(doc.id).delete();
  //   }
  //
   }


}
