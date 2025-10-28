import 'package:firebase_auth/firebase_auth.dart';

Future<String?> changePassword(String currentPassword, String newPassword) async {
  try {
    final user = FirebaseAuth.instance.currentUser!;
    
    // Reauthenticate
    final cred = EmailAuthProvider.credential(
      email: user.email!,
      password: currentPassword,
    );
    await user.reauthenticateWithCredential(cred);

    // Update password
    await user.updatePassword(newPassword);

    return "Password changed successfully";
  } on FirebaseAuthException catch (e) {
    return e.message;
  } catch (e) {
    return "Something went wrong: $e";
  }
}
