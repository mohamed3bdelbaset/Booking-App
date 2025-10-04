import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Controller/storge_controller.dart';

// ignore: must_be_immutable
class Profile_picture extends StatefulWidget {
  bool isaccountt;
  double height;
  double width;
  bool signin;
  String picture;
  Profile_picture(this.isaccountt, this.height, this.width,
      {this.signin = false, this.picture = '', super.key});

  @override
  State<Profile_picture> createState() => _Profile_pictureState();
}

class _Profile_pictureState extends State<Profile_picture> {
  File? pickedimage;
  List<String> link = [];
  @override
  Widget build(BuildContext context) {
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    String profilepic = widget.signin ||
            FirebaseAuth.instance.currentUser!.photoURL == null
        ? widget.picture == ''
            ? 'https://w7.pngwing.com/pngs/77/883/png-transparent-backpacking-silhouette-silhouette-microphone-animals-backpack.png'
            : widget.picture
        : FirebaseAuth.instance.currentUser!.photoURL!;
    return CachedNetworkImage(
      height: widget.height,
      width: widget.width,
      alignment: Alignment.center,
      placeholder: (context, url) => CircularProgressIndicator.adaptive(),
      errorWidget: (context, url, error) => Icon(Icons.error_outline),
      imageUrl: profilepic,
      imageBuilder: (context, imageProvider) => Container(
        decoration: BoxDecoration(
            border: Border.all(),
            shape: BoxShape.circle,
            image: pickedimage == null
                ? DecorationImage(image: imageProvider, fit: BoxFit.cover)
                : DecorationImage(
                    image: FileImage(pickedimage!), fit: BoxFit.cover)),
        child: widget.isaccountt == false
            ? SizedBox()
            : IconButton(
                onPressed: () => showAdaptiveActionSheet(
                    context: context,
                    androidBorderRadius: 15,
                    title: Text('Change Profile Picture',
                        style: TextStyle(
                            color: Colors.grey, fontSize: textmiddlefont)),
                    actions: <BottomSheetAction>[
                      BottomSheetAction(
                        title: Text('Take Photo',
                            style: TextStyle(
                                color: Colors.blue, fontSize: textlargefont)),
                        onPressed: (context) async {
                          XFile? image = await ImagePicker()
                              .pickImage(source: ImageSource.camera);
                          setState(() {
                            if (image != null) {
                              pickedimage = File(image.path);
                              storgecontroller()
                                  .uploadimage(pickedimage!, link);
                            }
                          });
                          Navigator.pop(context);
                          Future.delayed(
                            Duration(seconds: 5),
                            () {
                              if (link.isNotEmpty)
                                FirebaseAuth.instance.currentUser!
                                    .updatePhotoURL(link.last);
                            },
                          );
                        },
                      ),
                      BottomSheetAction(
                        title: Text('Choose from library',
                            style: TextStyle(
                                color: Colors.blue, fontSize: textlargefont)),
                        onPressed: (context) async {
                          XFile? image = await ImagePicker()
                              .pickImage(source: ImageSource.gallery);
                          setState(() {
                            if (image != null) {
                              pickedimage = File(image.path);
                              storgecontroller()
                                  .uploadimage(pickedimage!, link);
                            }
                          });
                          Navigator.pop(context);
                          Future.delayed(
                            Duration(seconds: 5),
                            () {
                              if (link.isNotEmpty)
                                FirebaseAuth.instance.currentUser!
                                    .updatePhotoURL(link.last);
                            },
                          );
                        },
                      )
                    ],
                    cancelAction: CancelAction(
                        title: Text('Cancel',
                            style: TextStyle(
                                color: Colors.blue, fontSize: textlargefont)))),
                icon: Icon(Icons.add_a_photo_outlined),
                color: Colors.black,
                iconSize: largetext(MediaQuery.of(context).size.height),
                alignment: Alignment.bottomRight,
              ),
      ),
    );
  }
}
