import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_themes/shared_color.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:share_plus/share_plus.dart';
import 'package:syncfusion_flutter_barcodes/barcodes.dart';

class Qrcode_screen extends StatefulWidget {
  const Qrcode_screen({super.key});

  @override
  State<Qrcode_screen> createState() => _Qrcode_screenState();
}

class _Qrcode_screenState extends State<Qrcode_screen> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      backgroundColor: color_section(index),
      appBar: AppBar(
        title: Container(
          padding: EdgeInsets.fromLTRB(
              screensize.width / 15, 3, screensize.width / 15, 3),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white)),
          child: Text('Color',
              style: TextStyle(color: Colors.white, fontSize: textlargefont)),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.close, color: Colors.white, size: iconsize + 5),
        ),
        actions: [
          IconButton(
            onPressed: () =>
                ImagePicker().pickImage(source: ImageSource.camera),
            icon: Icon(Icons.qr_code_2, color: Colors.white, size: iconsize),
          )
        ],
      ),
      body: screendesign(),
    );
  }

  screendesign() {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    String profilelink =
        'https://AceBus.com/${FirebaseAuth.instance.currentUser!.displayName != null ? FirebaseAuth.instance.currentUser!.displayName : FirebaseAuth.instance.currentUser!.email!.split('@')[0]}?igshid=${UserId}==';
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: () {
        index++;
        setState(() {});
      },
      child: Container(
        height: screensize.height,
        margin: EdgeInsets.only(bottom: 90),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: screensize.height / 2.5,
              width: screensize.width / 1.2,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20), color: Colors.white),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: screensize.height / 4,
                        child: SfBarcodeGenerator(
                          value: profilelink,
                          symbology: QRCode(
                              codeVersion: QRCodeVersion.auto,
                              inputMode: QRInputMode.alphaNumeric),
                          barColor: color_section(index),
                        ),
                      ),
                      CircleAvatar(
                          maxRadius: iconsize + 5,
                          backgroundColor: Colors.transparent,
                          backgroundImage: AssetImage('assets/translogo.png'))
                    ],
                  ),
                  Text(
                      '@${FirebaseAuth.instance.currentUser!.displayName != null && FirebaseAuth.instance.currentUser!.displayName != '' ? '${FirebaseAuth.instance.currentUser!.displayName!}' : 'username'}'
                          .toUpperCase(),
                      style: TextStyle(
                          color: color_section(index),
                          fontSize: textlargefont + 2,
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                  top: 10,
                  left: screensize.width / 11,
                  right: screensize.width / 11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.white,
                        fixedSize: Size(
                            screensize.width / 2.5, screensize.height / 12.8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    onPressed: () => Share.share(profilelink),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.ios_share,
                            color: Colors.grey.shade700, size: iconsize),
                        Text('Share Profile',
                            style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: textmiddlefont))
                      ],
                    ),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.white,
                        fixedSize: Size(
                            screensize.width / 2.5, screensize.height / 12.8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: profilelink))
                          .whenComplete(() => alert_widget(
                              'Link copied to cliboard', Icons.copy, context));
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.link,
                            color: Colors.grey.shade700, size: iconsize),
                        Text('Copy link',
                            style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: textmiddlefont))
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  color_section(int index) {
    if (index == 0) {
      return Colors.blueGrey;
    } else if (index / 5 == double.parse('${((index - 1) / 5).round()}.2')) {
      return Sharedcolors.suborange;
    } else if (index == 2 ||
        index / 5 == double.parse('${(((index - 1) / 5).round())}.4')) {
      return Sharedcolors.blue;
    } else if (index == 3 ||
        index / 5 == double.parse('${((index - 1) / 5).round()}.6')) {
      return Colors.cyan.shade900;
    } else if (index == 4 ||
        index / 5 == double.parse('${((index - 2) / 5).round()}.8')) {
      return Color(0xff11a6ac);
    } else if (index == 5 ||
        index / 5 == double.parse('${((index - 1) / 5).round()}')) {
      return Colors.blueGrey;
    }
    return Colors.black;
  }
}
