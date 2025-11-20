import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:iti_firebase/features/profile/data/model/app_user.dart';

class FirebaseRealtimeDB {
  FirebaseRealtimeDB._();

  static final FirebaseRealtimeDB instance = FirebaseRealtimeDB._();
  final DatabaseReference _ref = FirebaseDatabase.instance.ref();

  // constants
  static const String collectionPath = 'users';

  //insert user data
  Future<bool> addUserData(AppUser user) async {
    try {
      await _ref.child(collectionPath).child(user.uid).set(user.toJson());
      return true;
    } on FirebaseException catch (e) {
      rethrow;
    }
  }
}
