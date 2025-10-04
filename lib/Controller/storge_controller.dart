import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as path;

class storgecontroller {
  String _uri = '';
  String get uri => _uri;

  void uploadimage(File image, List<String> link) async {
    try {
      Reference ref =
          FirebaseStorage.instance.ref().child(path.basename(image.path));
      await ref.putFile(image);
      _uri = await ref.getDownloadURL();
      if (_uri != '') {
        link.add(_uri);
      }
    } catch (e) {
      print('Something went wrong');
    }
  }

  void deleteimage(String image) async {
    try {
      Reference ref = FirebaseStorage.instance
          .ref()
          .child(path.basename(image.substring(79, image.length - 53)));
      await ref.delete();
    } catch (e) {
      print('Something went wrong');
    }
  }
}
