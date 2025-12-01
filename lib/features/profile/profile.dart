import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  DocumentSnapshot? docsnap;
  String uid = FirebaseAuth.instance.currentUser!.uid;

  File? selectedImage;
  final ImagePicker _picker = ImagePicker();
  Timer? timer;

  @override
  void initState() {
    super.initState();
    loadUserData();
  }
  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (!mounted) return; // Always check!
      setState(() {
        // Update UI
      });
    });
  }
  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }


  loadUserData() async {
    String uid = FirebaseAuth.instance.currentUser!.uid;

      try {
        docsnap = await FirebaseFirestore.instance
            .collection('user')
            .doc(uid)
            .get();

        if (docsnap == null || !docsnap!.exists) {
          print("USER NOT FOUND IN FIRESTORE");
          return;
        }

        if (mounted) {
          setState(() {});
        }

        // print("User Name: ${docsnap!.get("Name")}");
        // print("User Email: ${docsnap!.get("Email")}");
        // print("Wallet: ${docsnap!.get("Wallet")}");
      } catch (e) {
        print("ERROR GETTING USER DATA: $e");
      }


  }


  Future getImage() async {
    var image = await _picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;

    selectedImage = File(image.path);
    setState(() {});

    uploadImage();
  }

  uploadImage() async {
    String path = "profileImages/$uid.jpg";

    Reference ref = FirebaseStorage.instance.ref().child(path);
    UploadTask task = ref.putFile(selectedImage!);

    String downloadUrl = await (await task).ref.getDownloadURL();

    await FirebaseFirestore.instance
        .collection('user')
        .doc(uid)
        .update({"Profile": downloadUrl});

    loadUserData(); // reload updated data
  }

  @override
  Widget build(BuildContext context) {
    if (docsnap == null) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    String name = docsnap!.get("Name");
    String email = docsnap!.get("Email");
    String? profileUrl =
    docsnap!.data().toString().contains("Profile") ? docsnap!["Profile"] : null;

    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                padding: EdgeInsets.only(top: 45, left: 20, right: 20),
                height: MediaQuery.of(context).size.height / 4.3,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.elliptical(
                      MediaQuery.of(context).size.width,
                      105,
                    ),
                  ),
                ),
              ),

              Center(
                child: Container(
                  margin: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height / 6.3,
                  ),
                  child: GestureDetector(
                    onTap: getImage,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: selectedImage != null
                          ? Image.file(
                        selectedImage!,
                        height: 120,
                        width: 120,
                        fit: BoxFit.cover,
                      )
                          : profileUrl == null
                          ? Image.asset(
                        "assets/boy.jpg",
                        height: 120,
                        width: 120,
                        fit: BoxFit.cover,
                      )
                          : Image.network(
                        profileUrl,
                        height: 120,
                        width: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 50.0),
                child: Center(
                  child: Text(
                    name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Poppins",
                    ),
                  ),
                ),
              ),
            ],
          ),


          profileBox("Name", name, Icons.person),

          profileBox("Email", email, Icons.email),

          profileBox("Terms and Conditions", "", Icons.bookmark),

          GestureDetector(
            onTap: () {
              FirebaseAuth.instance.currentUser!.delete();
            },
            child: profileBox("Delete Account", "", Icons.delete),
          ),

          GestureDetector(
            onTap: () {
              FirebaseAuth.instance.signOut();
            },
            child: profileBox("Logout", "", Icons.logout),
          ),
        ],
      ),
    );
  }

  Widget profileBox(String title, String value, IconData icon) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, size: 35),
          SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w700)),
              if (value.isNotEmpty)
                Text(value,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }
}
