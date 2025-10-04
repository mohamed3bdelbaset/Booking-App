import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:restart_app/restart_app.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Controller/notification_controller.dart';
import 'package:second_project/Shared/Shared_screen/0tp_screen.dart';
import 'package:second_project/Shared/Shared_screen/previouslogin_screen.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Controller/storge_controller.dart';
import 'package:second_project/User/User_view/Resetpassword_screen.dart';
import 'package:second_project/Controller/company_controller.dart';
import 'package:second_project/Shared/Shared_screen/navigation_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class usercontroller {
  String? Exceptioncode;

  Future signin(TextEditingController Email, TextEditingController Password,
      BuildContext context) async {
    try {
      final Credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
              email: Email.text.trim(), password: Password.text.trim())
          .whenComplete(() => Restart.restartApp());

      BlocProvider.of<Tripcontroller>(context).gettrip();
      BlocProvider.of<companycontroller>(context).getcompany();
      UserId = FirebaseAuth.instance.currentUser!.uid;
      return Credential;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-email') {
        Exceptioncode = 'invalid-email';
        alert_widget('invalid-email.', Icons.attach_email_outlined, context);
      } else if (e.code == 'user-not-found') {
        Exceptioncode = 'No user found for that email.';
        alert_widget('No user found for that email.', Icons.person_off_outlined,
            context);
      } else if (e.code == 'wrong-password') {
        Exceptioncode = 'Wrong password provided for that user.';
        alert_widget('Wrong password provided for that user.',
            Icons.error_outline, context);
      }
    } catch (e) {
      print(e);
    }
  }

  Future signup(TextEditingController Email, TextEditingController Password,
      BuildContext context) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
              email: Email.text.trim(), password: Password.text.trim())
          .whenComplete(() => BlocProvider.of<notificationcontroller>(context)
              .getnotification());
      UserId = FirebaseAuth.instance.currentUser!.uid;
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.message}');
      if (e.message == 'Password should be at least 6 characters') {
        Exceptioncode = 'weak-password';
        alert_widget('Weak-password', Icons.password, context);
      } else if (e.message == 'The email address is badly formatted.') {
        Exceptioncode == 'Invalid-email';
        alert_widget('invalid-email.', Icons.attach_email_outlined, context);
      } else if (e.message ==
          'The email address is already in use by another account.') {
        Exceptioncode == 'email-already-in-use';
        alert_widget('Email-already-in-use', Icons.person, context);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> resetpassword(
      TextEditingController NewPassword, BuildContext context) async {
    try {
      await FirebaseAuth.instance.currentUser!.updatePassword(NewPassword.text);
      alert_widget('password has been changed', Icons.done, context);
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.message}');
    } catch (e) {
      print(e);
    }
  }

  Future<void> forgetpassword(
      TextEditingController Email, BuildContext context) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: Email.text);
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => Resetpassword_screen(Email)));
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.message}');
      if (e.code == 'invalid-email') {
        Exceptioncode = 'invalid-email';
        alert_widget('invalid-email.', Icons.attach_email_outlined, context);
      } else if (e.code == 'user-not-found') {
        Exceptioncode = 'No user found for that email.';
        alert_widget('No user found for that email.', Icons.person_off_outlined,
            context);
      }
    } catch (e) {
      print(e);
    }
  }

  Future editaccount(TextEditingController DisplayName,
      TextEditingController phoneNumber) async {
    try {
      await FirebaseAuth.instance.currentUser!
          .updateDisplayName(DisplayName.text.trim());
      /*  await FirebaseAuth.instance.verifyPhoneNumber(
          phoneNumber: phoneNumber.text,
          timeout: const Duration(seconds: 10),
          verificationCompleted: (credential) async {
            await FirebaseAuth.instance.currentUser!
                .updatePhoneNumber(credential);
            // either this occurs or the user needs to manually enter the SMS code
          },
          verificationFailed: (FirebaseAuthException e) {
            print('..............................$e');
          },
          codeSent: (verificationId, [forceResendingToken]) async {
            String smsCode = '';
            // get the SMS code from the user somehow (probably using a text field)
            PhoneAuthCredential phoneCredential = PhoneAuthProvider.credential(
                verificationId: verificationId, smsCode: smsCode);
            FirebaseAuth.instance.currentUser!
                .updatePhoneNumber(phoneCredential);
          },
          codeAutoRetrievalTimeout: (String) {
            print('..............................$String');
          });*/
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.message}');
    } catch (e) {
      print(e);
    }
  }

  Future<void> deleteaccount(BuildContext context) async {
    String? photoURL = FirebaseAuth.instance.currentUser!.photoURL;
    print(photoURL);
    try {
      await FirebaseAuth.instance.currentUser!.delete();
      if (photoURL != '' && photoURL != null) {
        storgecontroller().deleteimage(photoURL);
      }
      SharedPreferences shared = await SharedPreferences.getInstance();
      if (shared.getStringList('logininfo') == null) {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => Navigationbar_screen()),
            (route) => false);
      } else {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => previouslogin_screen()),
            (route) => false);
      }
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.code}');
      if (e.code == 'requires-recent-login') {
        alert_widget(
            'You can\'t delete your account at this time! You could login and try again.',
            Icons.error_outline,
            context);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> phoneverify(
      String countrycode, TextEditingController phonenumber) async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: countrycode + phonenumber.text,
      verificationCompleted: (PhoneAuthCredential credential) {},
      verificationFailed: (FirebaseAuthException e) {},
      codeSent: (String verificationId, int? resendToken) {},
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  Future signinwithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? gUser = await GoogleSignIn().signIn();
      final GoogleSignInAuthentication gAuth = await gUser!.authentication;
      final Credential = GoogleAuthProvider.credential(
          accessToken: gAuth.accessToken, idToken: gAuth.idToken);
      return await FirebaseAuth.instance
          .signInWithCredential(Credential)
          .whenComplete(() async {
        BlocProvider.of<Tripcontroller>(context).gettrip();
        BlocProvider.of<companycontroller>(context).getcompany();
        UserId = await FirebaseAuth.instance.currentUser!.uid;
        Restart.restartApp();
      });
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.message}');
    } catch (e) {
      print(e);
    }
  }

  static Future sendOtp(BuildContext context, String phoneNumber) async {
    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) {},
        verificationFailed: (FirebaseAuthException e) {
          if (e.code == 'invalid-phone-number')
            alert_widget('رقم الهاتف غير صحيح', Icons.error_outline, context);
        },
        codeSent: (String verificationId, int? resendToken) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => Otp_screen(
                      phoneNumber: phoneNumber,
                      verificationId: verificationId)));
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.code}');
    } catch (e) {
      print(e);
    }
  }

  static Future<bool> signInWithNum(
      BuildContext context, String verificationId, String sms) async {
    try {
      // SharedPreferences shared = await SharedPreferences.getInstance();
      // Create a PhoneAuthCredential with the code
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
          verificationId: verificationId, smsCode: sms);

      // Sign the user in (or link) with the credential
      await FirebaseAuth.instance
          .signInWithCredential(credential)
          .then((value) {
        if (value.user != null) {}
      });
      return true;
    } on FirebaseAuthException catch (e) {
      print('Failed with error code: ${e.code}');
      return false;
    } catch (e) {
      print(e);
      return false;
    }
  }
}
