import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

class NotificationService {
  static final _firestore = FirebaseFirestore.instance;

  /// Call after login — saves device token to user's Firestore doc
  static Future<void> registerDevice() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final deviceState = await OneSignal.User.getOnesignalId();
    if (deviceState == null) return;

    await _firestore.collection('users').doc(user.uid).update({
      'oneSignalId': deviceState,
    });
  }

  /// Call when a new post is created — notifies all users
  /// This should ideally run from a Cloud Function, but can be called
  /// from the app for now (move to backend later for security)
  static Future<void> notifyNewPost({
    required String posterName,
    required String postTitle,
  }) async {
    // Get all user OneSignal IDs
    final users = await _firestore.collection('users').get();
    final ids = users.docs
        .map((d) => d.data()['oneSignalId'] as String?)
        .whereType<String>()
        .toList();

    if (ids.isEmpty) return;

    await OneSignal.Notifications.requestPermission(true);

    // Use OneSignal REST API via http package for server-side send
    // For now this is a placeholder — move to Cloud Function in prod
    // See: https://documentation.onesignal.com/reference/create-notification
  }
}
