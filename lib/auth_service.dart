import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  //we keep the instance private so only this class handles Auth
  //singleton
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Sign In Method 
  Future<User?> signIn({
    required String email, 
    required String password,
  }) async{
    try{
      final UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e){
      //Handle specific Firebase errors (Upper Level requirement)
      if (e.code == 'user-not-found'){
        throw Exception('No user found for that email,');
      } else if(e.code == 'Wrong password'){
        throw Exception('Wrong password provided');
      }else{
        throw Exception(e.message ?? 'An error occured');
      }
    } catch (e){
      throw Exception('system error: $e');
    }
  }

  //Sign up Method (create method)
  Future<User?> signUp({
    required String email, 
    required String password, 
  }) async {
    try {
      final UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use'){
        throw Exception ('An account already exists for that email.');
      } else if (e.code == 'invalid-email'){
        throw Exception('That email address is not valid.');
      } else if (e.code == 'weak password'){
        throw Exception('Password is too weak (must be atleast 6 charcaters).');
      } else{
        throw Exception(e.message ?? 'An error occurred.');
      }
    } catch (e){
      throw Exception('System error: ');
    }
  } 
  //sign out method
  Future<void> signOut() async{
    await _auth.signOut();
  }

}