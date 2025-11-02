import 'package:cloud_firestore/cloud_firestore.dart';


class UserModel {
  String email;
  String name;
  String photoURL;
  String provider;
  String uid;
  String createdAt;

  UserModel({
    required this.email, required this.name, required this.photoURL,
    required this.provider, required this.uid, required this.createdAt
});

  factory UserModel.fromJson(DocumentSnapshot snapshot) {
    return UserModel(
        email: snapshot['email'],
        name: snapshot['name'],
        photoURL: snapshot['photoURL'],
        provider: snapshot['provider'],
        uid: snapshot['uid'],
        createdAt: snapshot['uid'],
    );
  }
}