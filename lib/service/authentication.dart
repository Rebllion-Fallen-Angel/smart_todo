import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class Authentication {
  Future<void> registerUser(String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      String uid = userCredential.user!.uid;
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'email': email,
        'password': password,
      });

      Get.snackbar("Success", "User Registered Successfully");
    } catch (e) {
      Get.snackbar("Error", "Registration Failed");
    }
  }

  Future<void> loginUser(String email, String password) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (FirebaseAuth.instance.currentUser != null) {
        Get.snackbar("Success", "Login Successful");
      } else {
        Get.snackbar("Error", "Login Failed");
      }
    } catch (e) {
      print('Error logging in user: $e');
    }
  }

  Future<void> getCurrentUser() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      DocumentSnapshot snapshot =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .get();

      print(snapshot.data());
    }
  }

  Future<void> addTodo(String title, String description) async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('todos')
          .add({
            'title': title,
            'description': description,
            'isDone': false,
            'timestamp': Timestamp.now(),
          });
        Get.snackbar("Success", "Todo Added Successfully");
    }
  }

  Future<void> toggleTodoStatus(String todoId, bool currentStatus) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('todos')
          .doc(todoId)
          .update({'isDone': !currentStatus});
    }
  }

  Stream<QuerySnapshot> getTodos() {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      return FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('todos')
          .orderBy('timestamp', descending: true)
          .snapshots();
    } else {
      return const Stream.empty();
    }
  }

  Future<void> deletedTodo(String todoId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('todos')
          .doc(todoId)
          .delete();
      Get.snackbar("Success", "Todo Deleted Successfully");
    }
  }

  Future<void> updateTodo(
    String todoId, 
    String newTitle, 
    String newDescription
    ) async {
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .collection('todos')
              .doc(todoId)
              .update({
                'title': newTitle,
                'description': newDescription,
                'timestamp': Timestamp.now(),
              });
          Get.snackbar("Success", "Todo Updated Successfully");
        }
    }

  Future<void> logoutUser() async {
    await FirebaseAuth.instance.signOut();
    Get.offAllNamed('/login');
  }
}
