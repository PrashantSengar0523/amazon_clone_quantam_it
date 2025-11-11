// ignore_for_file: use_build_context_synchronously, avoid_print, deprecated_member_use
import 'package:your_gate/routes/app_routes.dart';
import 'package:your_gate/utils/popups/dialogs.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../utils/constants/api_constants.dart';

class LoginController extends GetxController {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static bool _isInitialized = false;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var termsConditionCheck = false.obs;

  static Future<void> initSignIn() async {
    if (!_isInitialized) {
      _isInitialized = true;
    }
  }

  Future<void> _completeLogin(
    User user, {
    String successMessage = "Login Successful",
  }) async {
    await _createUserProfileIfNotExists(user);
    await storageService.write(authTokenKey, user.uid);
    Get.offAllNamed(AppRoutes.navigationView);
    TDialogs.customToast(message: successMessage, isSucces: true);
  }

  Future<void> signInWithEmailAndPassword(BuildContext context) async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      TDialogs.customToast(message: "Email and Password cannot be empty");
      return;
    }
    if (password.length < 6) {
      TDialogs.customToast(message: "Password must be at least 6 characters");
      return;
    }

    try {
      isLoading.value = true;

      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        throw FirebaseAuthException(code: 'null-user', message: 'User is null');
      }

      await _completeLogin(user);
    } on FirebaseAuthException catch (e) {
      if (e.code == "user-not-found" || e.code == "invalid-credential") {
        final methods = await _auth.fetchSignInMethodsForEmail(email);
        if (methods.isEmpty) {
          try {
            final created = await _auth.createUserWithEmailAndPassword(
              email: email,
              password: password,
            );
            final user = created.user;
            if (user != null && !user.emailVerified) {
              await user.sendEmailVerification();
            }
            if (user != null) {
              await _completeLogin(
                user,
                successMessage: "Account created successfully",
              );
            }
            return;
          } on FirebaseAuthException catch (createError) {
            if (createError.code != "email-already-in-use") rethrow;
            final retry = await _auth.signInWithEmailAndPassword(
              email: email,
              password: password,
            );
            if (retry.user != null) {
              await _completeLogin(retry.user!);
            }
            return;
          }
        }

        if (!methods.contains("password")) {
          final providers = methods.join(", ");
          TDialogs.customToast(
            message:
                "This email is registered with $providers. Use the same method to sign in.",
          );
          return;
        }

        TDialogs.customToast(message: "Incorrect email or password.");
        return;
      }
    } catch (e) {
      TDialogs.customToast(message: "Authentication failed. Please try again.");
    } finally {
      isLoading.value = false;
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      await initSignIn();

      final provider = GoogleAuthProvider();

      final UserCredential userCredential = await _auth.signInWithProvider(
        provider,
      );
      final User? user = userCredential.user;

      if (user == null) {
        throw Exception("Firebase user is null after sign-in");
      }

      await _completeLogin(user, successMessage: "Google Sign-In Successful");

      return userCredential;
    } on FirebaseAuthException catch (e) {
      print(
        "FirebaseAuthException during Google Sign-In: ${e.code} - ${e.message}",
      );

      return null;
    } catch (e) {
      print("Google Sign-In Error: $e");
      TDialogs.customToast(message: "Google Sign-In failed. Please try again.");
      return null;
    }
  }

  Future<void> _createUserProfileIfNotExists(User? user) async {
  if (user == null) return;

  final userDocRef = _firestore.collection('users').doc(user.uid);
  final userDoc = await userDocRef.get();

  if (!userDoc.exists) {
    await userDocRef.set({
      'uid': user.uid,
      'name': user.displayName ?? 'Guest User',
      'email': user.email ?? '',
      'photoURL': user.photoURL ?? '',
      'provider': user.providerData.isNotEmpty
          ? user.providerData[0].providerId
          : 'email',
      'createdAt': FieldValue.serverTimestamp(),
    });

    final cartRef = _firestore.collection('carts').doc(user.uid);
    await cartRef.set({
      'userId': user.uid,
      'createdAt': FieldValue.serverTimestamp(),
      'items': [], 
    });

    print("User profile and empty cart created for ${user.email}");
  } else {
    final cartRef = _firestore.collection('carts').doc(user.uid);
    if (!(await cartRef.get()).exists) {
      await cartRef.set({
        'userId': user.uid,
        'createdAt': FieldValue.serverTimestamp(),
        'items': [],
      });
      print("Empty cart created for existing user ${user.email}");
    }
  }
}


  Future<void> signOut() async {
    try {
      await _auth.signOut();
      storageService.remove(authTokenKey);

      Get.offAllNamed(AppRoutes.loginView);
      TDialogs.customToast(message: "Logged out successfully", isSucces: true);
    } catch (e) {
      print('Error signing out: $e');
      TDialogs.customToast(message: "Error signing out.");
    }
  }

  static User? getCurrentUser() => _auth.currentUser;
}
