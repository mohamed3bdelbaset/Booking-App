// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:share_plus/share_plus.dart';

// ignore: must_be_immutable
class Share_widget extends StatefulWidget {
  bool isprofile = false;
  String link;
  Share_widget(this.isprofile, this.link, {super.key});

  @override
  State<Share_widget> createState() => _Share_widgetState();
}

class _Share_widgetState extends State<Share_widget> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return IconButton(
      onPressed: () => showModalBottomSheet(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        context: context,
        builder: (context) => Container(
          height: share_widgetheight(screensize.height),
          decoration: BoxDecoration(
              color: Theme.of(context).dialogBackgroundColor,
              borderRadius: BorderRadius.circular(10)),
          margin: EdgeInsets.fromLTRB(15, 0, 15, 25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(
                  color: Colors.grey.shade400,
                  thickness: 6,
                  endIndent: screensize.width / 2.5,
                  indent: screensize.width / 2.5),
              Text('  Share\n',
                  style: TextStyle(
                      fontSize: textlargefont, fontWeight: FontWeight.w500)),
              Container(
                height: screensize.height / 13.33,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: ClampingScrollPhysics(),
                  padding: EdgeInsets.only(left: 20, right: 20),
                  children: [
                    shareappsection('assets/whatsapp.png', 'Whatsapp'),
                    shareappsection('assets/facebook.png', 'Facebook'),
                    shareappsection('assets/twitter.png', 'Twitter'),
                    shareappsection('assets/email.png', 'Email'),
                    shareappsection('assets/messages.png', 'Messages'),
                    shareappsection('assets/telegram.png', 'Telegran'),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        Share.share(widget.link);
                      },
                      child: Column(
                        children: [
                          CircleAvatar(
                              backgroundColor: Colors.grey.shade300,
                              maxRadius: iconsize - 2,
                              minRadius: iconsize - 2,
                              child: Icon(Icons.more_horiz,
                                  size: textlargefont, color: Colors.black)),
                          Text('more',
                              style: TextStyle(
                                  color: Colors.grey, fontSize: textsmallfont))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                  color: Colors.grey,
                  thickness: 1.5,
                  endIndent: screensize.width / 10,
                  indent: screensize.width / 10),
              ListTile(
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: widget.link))
                        .whenComplete(
                      () => ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          duration: Duration(seconds: 1),
                          backgroundColor: Colors.transparent,
                          elevation: 0.0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          content: Container(
                            height: 45,
                            margin: EdgeInsets.only(left: 50, right: 50),
                            decoration: BoxDecoration(
                                color:
                                    Theme.of(context).scaffoldBackgroundColor,
                                border: Border.all(),
                                borderRadius: BorderRadius.circular(12)),
                            alignment: Alignment.center,
                            child: Text('Copied',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: textmiddlefont)),
                          ),
                        ),
                      ),
                    );
                    Navigator.pop(context);
                  },
                  leading: Container(
                      height: iconsize + 15,
                      width: iconsize + 15,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: Colors.grey.shade300),
                      child: Icon(Icons.copy,
                          color: Colors.black, size: iconsize)),
                  title: Text('Copy link',
                      style: TextStyle(fontSize: textmiddlefont)))
            ],
          ),
        ),
      ),
      icon: Icon(Icons.ios_share,
          size: widget.isprofile ? iconsize - 4 : iconsize),
    );
  }

  shareappsection(String url, String data) {
    return InkWell(
      onTap: () => showDialog(
          context: context,
          builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                title: Align(
                  alignment: Alignment.center,
                  child: Text(
                    '"AceBus" wants to open\n             "${data}"',
                    style: TextStyle(
                        fontSize:
                            middletext(MediaQuery.of(context).size.height)),
                  ),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Divider(color: Colors.grey),
                    Padding(
                      padding: const EdgeInsets.only(left: 45.0),
                      child: Row(
                        children: [
                          TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                'Cancel',
                                style: TextStyle(
                                    fontSize: middletext(
                                        MediaQuery.of(context).size.height)),
                              )),
                          TextButton(
                              onPressed: () {},
                              child: Text(
                                'Open',
                                style: TextStyle(
                                    fontSize: middletext(
                                        MediaQuery.of(context).size.height)),
                              ))
                        ],
                      ),
                    ),
                  ],
                ),
              )),
      child: Padding(
        padding: const EdgeInsets.only(right: 20),
        child: Column(
          children: [
            CircleAvatar(
                backgroundImage: AssetImage(url),
                maxRadius: iconSize(MediaQuery.of(context).size.height) - 2,
                minRadius: iconSize(MediaQuery.of(context).size.height) - 2),
            Text(data,
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: smalltext(MediaQuery.of(context).size.height)))
          ],
        ),
      ),
    );
  }
}
