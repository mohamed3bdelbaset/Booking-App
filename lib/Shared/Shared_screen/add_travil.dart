import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Controller/storge_controller.dart';
import 'package:second_project/Controller/company_controller.dart';
import 'package:second_project/Model/company_model.dart';
import 'package:second_project/States/company_states.dart';
import 'package:second_project/Controller/payment_controller.dart';

import '../Shared_widget/responsive_widget.dart';
import '../Shared_widget/time_widget.dart';

class Add_trip extends StatefulWidget {
  const Add_trip({super.key});

  @override
  State<Add_trip> createState() => _Add_tripState();
}

class _Add_tripState extends State<Add_trip> {
  TextEditingController tripnamecontroller = TextEditingController();
  TextEditingController airlinecontroller = TextEditingController();
  TextEditingController traveltimecontroller = TextEditingController();
  TextEditingController timeoftravilcontroller = TextEditingController();
  TextEditingController descriptioncontroller = TextEditingController();
  TextEditingController fromcontroller = TextEditingController();
  TextEditingController tocontroller = TextEditingController();
  TextEditingController passengerscontroller = TextEditingController();
  TextEditingController pricecontroller = TextEditingController();
  TextEditingController discountcontroller = TextEditingController();
  TextEditingController travelhourcontroller = TextEditingController();
  TextEditingController arrivalhourcontroller = TextEditingController();

  GlobalKey<FormState> namekey = GlobalKey<FormState>();
  GlobalKey<FormState> airlinekey = GlobalKey<FormState>();
  GlobalKey<FormState> traveltimekey = GlobalKey<FormState>();
  GlobalKey<FormState> timeoftravelkey = GlobalKey<FormState>();
  GlobalKey<FormState> descriptionkey = GlobalKey<FormState>();
  GlobalKey<FormState> fromkey = GlobalKey<FormState>();
  GlobalKey<FormState> tokey = GlobalKey<FormState>();
  GlobalKey<FormState> passengerskey = GlobalKey<FormState>();
  GlobalKey<FormState> pricekey = GlobalKey<FormState>();
  GlobalKey<FormState> discountkey = GlobalKey<FormState>();
  GlobalKey<FormState> travelhourkey = GlobalKey<FormState>();
  GlobalKey<FormState> arrivalhourkey = GlobalKey<FormState>();

  GlobalKey<FormState> _formstate = GlobalKey<FormState>();

  File? pickedimage;
  File? pickedimagelogo;
  List<File> imgs = [];
  List<String> link = [];
  List<String> imagelogo = [];
  List<String> tripimage = [];
  List<String> finalimage = [];
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    companycontroller requstcontroller =
        BlocProvider.of<companycontroller>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        title: Text('Add your trip', style: TextStyle(fontSize: textlargefont)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: requstcontroller.company.isNotEmpty ||
              UserId == admin
          ? TextButton(
              onPressed: () => BlocProvider.of<paymentcontroller>(context)
                  .getpayment()
                  .whenComplete(
                () {
                  if (!_formstate.currentState!.validate()) {
                  } else if (BlocProvider.of<paymentcontroller>(context)
                      .payment
                      .isEmpty) {
                    alert_widget('You did\'t add payment method yet',
                        Icons.error_outline, context);
                  } else if (pickedimage == null ||
                      pickedimagelogo == null ||
                      imgs.isEmpty) {
                    alert_widget('You should pick image',
                        Icons.add_a_photo_outlined, context);
                  } else if (DateTime.parse(traveltimecontroller.text).isBefore(
                          DateTime.now().add(Duration(
                              days: 30,
                              hours: int.parse(travelhourcontroller.text
                                  .substring(0, 2))))) ||
                      DateTime.parse(timeoftravilcontroller.text).isBefore(
                          DateTime.now().add(Duration(
                              days: 30,
                              hours: int.parse(
                                  travelhourcontroller.text.substring(0, 2)))))) {
                    alert_widget(
                        'To add a flight, the travel time must be greater than 30 days. To add a change of flight date',
                        Icons.error_outline,
                        context);
                  } else {
                    storgecontroller().uploadimage(pickedimage!, tripimage);
                    storgecontroller().uploadimage(pickedimagelogo!, imagelogo);
                    for (int i = 0; i < imgs.length; i++) {
                      storgecontroller().uploadimage(imgs[i], link);
                    }
                    alert_widget('Wait !', Icons.incomplete_circle, context);
                    Future.delayed(
                      Duration(seconds: 10),
                      () async {
                        finalimage.add(tripimage.last);
                        for (int i = 0; i < link.length; i++) {
                          finalimage.add(link[i]);
                        }
                        tripmodel _newtrip = tripmodel(
                            Airlineimage: await imagelogo.first,
                            Airlinename: airlinecontroller.text,
                            Availablepassengers:
                                int.parse(passengerscontroller.text),
                            Traveltime: traveltimecontroller.text,
                            timeofarrival: timeoftravilcontroller.text,
                            tripfrom: fromcontroller.text,
                            tripto: tocontroller.text,
                            tripName: tripnamecontroller.text,
                            tripdiscount: int.parse(discountcontroller.text),
                            tripdescription: descriptioncontroller.text,
                            Arrivalhour: arrivalhourcontroller.text,
                            Travelhour: travelhourcontroller.text,
                            User: UserId,
                            username: FirebaseAuth
                                        .instance.currentUser!.displayName ==
                                    null
                                ? ''
                                : '${FirebaseAuth.instance.currentUser!.displayName}',
                            userphone: FirebaseAuth
                                        .instance.currentUser!.phoneNumber ==
                                    null
                                ? ''
                                : '${FirebaseAuth.instance.currentUser!.phoneNumber}',
                            userphoto: FirebaseAuth
                                        .instance.currentUser!.photoURL ==
                                    null
                                ? ''
                                : '${FirebaseAuth.instance.currentUser!.photoURL}',
                            tripid: '',
                            tripimage: await finalimage,
                            tripprice: double.parse(pricecontroller.text));
                        BlocProvider.of<Tripcontroller>(context)
                            .addtrip(_newtrip)
                            .whenComplete(() =>
                                BlocProvider.of<Tripcontroller>(context)
                                    .gettrip())
                            .then((value) => alert_widget(
                                'Add your Trip is process success can see it in your trips ',
                                Icons.done,
                                context))
                            .whenComplete(() => resetpage());
                      },
                    );
                  }
                },
              ),
              style: TextButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  elevation: 10.0,
                  fixedSize:
                      Size(screensize.width / 1.5, screensize.height / 20),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10))),
              child: Text('Submit',
                  style:
                      TextStyle(color: Colors.white, fontSize: textlargefont)),
            )
          : null,
      body: BlocBuilder<companycontroller, companystates>(
        builder: (context, state) {
          if (state is getcompanyloadingstates) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (requstcontroller.company.isEmpty &&
              FirebaseAuth.instance.currentUser!.uid != admin) {
            return requst();
          } else {
            return ListView(
              children: [
                Form(
                  key: _formstate,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 80),
                    child: Column(
                      children: [
                        Container(
                          height: screensize.height / 3.6,
                          width: screensize.width / 1.2,
                          margin: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all()),
                          child: Center(
                              child: InkWell(
                            onTap: () async {
                              XFile? img = await ImagePicker()
                                  .pickImage(source: ImageSource.gallery);
                              setState(() {
                                if (img != null) {
                                  pickedimage = File(img.path);
                                }
                              });
                            },
                            child: pickedimage == null
                                ? Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.add_a_photo,
                                          size: textlargefont + 15,
                                          color: Colors.grey),
                                      Text('add image for your trip',
                                          style: TextStyle(
                                              fontSize: textmiddlefont))
                                    ],
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        image: DecorationImage(
                                            image: FileImage(pickedimage!),
                                            fit: BoxFit.fill)),
                                  ),
                          )),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Custom_filed(fieldmodel(
                              hinttext: 'trip name',
                              texttype: TextInputType.text,
                              actiontype: TextInputAction.next,
                              controller: tripnamecontroller,
                              key: namekey,
                              onSubmit: (x) {})),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: screensize.width / 1.25,
                              child: Custom_filed(fieldmodel(
                                  hinttext: 'airline',
                                  texttype: TextInputType.text,
                                  actiontype: TextInputAction.next,
                                  controller: airlinecontroller,
                                  key: airlinekey,
                                  onSubmit: (x) {})),
                            ),
                            InkWell(
                              onTap: () async {
                                XFile? img = await ImagePicker()
                                    .pickImage(source: ImageSource.gallery);
                                setState(() {
                                  if (img != null) {
                                    pickedimagelogo = File(img.path);
                                  }
                                });
                              },
                              child: pickedimagelogo == null
                                  ? Padding(
                                      padding: const EdgeInsets.only(right: 10),
                                      child: Icon(Icons.add_a_photo,
                                          size: iconsize + 5),
                                    )
                                  : Container(
                                      height: screensize.height / 16,
                                      width: screensize.height / 16,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                            image: FileImage(pickedimagelogo!),
                                            fit: BoxFit.fill),
                                      ),
                                    ),
                            )
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                style: TextButton.styleFrom(
                                    fixedSize:
                                        Size(screensize.width / 2.12, 80)),
                                onPressed: () async {
                                  DateTime? date = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime.now(),
                                      lastDate: DateTime.now()
                                          .add(Duration(days: 720)));
                                  setState(() {
                                    if (date != null) {
                                      traveltimecontroller.text =
                                          date.toString().substring(0, 10);
                                    }
                                  });
                                },
                                child: Custom_filed(fieldmodel(
                                  hinttext: 'Travel time',
                                  texttype: TextInputType.text,
                                  actiontype: TextInputAction.next,
                                  controller: traveltimecontroller,
                                  key: traveltimekey,
                                  enabled: false,
                                  onSubmit: (x) {},
                                )),
                              ),
                              TextButton(
                                style: TextButton.styleFrom(
                                    fixedSize:
                                        Size(screensize.width / 2.12, 80)),
                                onPressed: () async {
                                  DateTime? date = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime.now(),
                                      lastDate: DateTime.now()
                                          .add(Duration(days: 720)));
                                  setState(() {
                                    if (date != null) {
                                      timeoftravilcontroller.text =
                                          date.toString().substring(0, 10);
                                    }
                                  });
                                },
                                child: Custom_filed(fieldmodel(
                                  hinttext: 'Time of arrival',
                                  texttype: TextInputType.text,
                                  actiontype: TextInputAction.next,
                                  controller: timeoftravilcontroller,
                                  key: timeoftravelkey,
                                  enabled: false,
                                  onSubmit: (x) {},
                                )),
                              ),
                            ],
                          ),
                        ),
                        Custom_filed(fieldmodel(
                            hinttext: 'trip description',
                            texttype: TextInputType.text,
                            actiontype: TextInputAction.next,
                            controller: descriptioncontroller,
                            key: descriptionkey,
                            onSubmit: (x) {})),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Time_widget('Travel Hour', travelhourcontroller,
                                travelhourkey),
                            Time_widget('Arrival Hour', arrivalhourcontroller,
                                arrivalhourkey),
                          ],
                        ),
                        TextButton(
                            onPressed: () {
                              pickimg();
                            },
                            child: Text('Add activity',
                                style: TextStyle(fontSize: textmiddlefont))),
                        Container(
                          height: screensize.height / 5.8,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all()),
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              for (int i = 0; i < imgs.length; i++)
                                activity(imgs[i]),
                            ],
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: 20.0, bottom: 10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 80,
                                width: screensize.width / 2.2,
                                child: Custom_filed(fieldmodel(
                                    hinttext: 'From',
                                    texttype: TextInputType.text,
                                    actiontype: TextInputAction.next,
                                    controller: fromcontroller,
                                    key: fromkey,
                                    onSubmit: (x) {})),
                              ),
                              Container(
                                height: 80,
                                width: screensize.width / 2.2,
                                child: Custom_filed(fieldmodel(
                                    hinttext: 'To',
                                    texttype: TextInputType.text,
                                    actiontype: TextInputAction.next,
                                    controller: tocontroller,
                                    key: tokey,
                                    onSubmit: (x) {})),
                              ),
                            ],
                          ),
                        ),
                        Custom_filed(fieldmodel(
                            hinttext: 'Available passengers',
                            texttype: TextInputType.number,
                            actiontype: TextInputAction.next,
                            lenght: 3,
                            controller: passengerscontroller,
                            key: passengerskey,
                            onSubmit: (x) {})),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: 10.0, bottom: 10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 80,
                                width: screensize.width / 2.33,
                                child: Custom_filed(fieldmodel(
                                    hinttext: 'Price',
                                    texttype: TextInputType.numberWithOptions(
                                        decimal: true),
                                    actiontype: TextInputAction.next,
                                    controller: pricecontroller,
                                    key: pricekey,
                                    onSubmit: (x) {})),
                              ),
                              Text('\$\n',
                                  style: TextStyle(
                                      color: Colors.orange,
                                      fontSize: iconsize)),
                              Container(
                                height: 80,
                                width: screensize.width / 2.33,
                                child: Custom_filed(fieldmodel(
                                    hinttext: 'Discount',
                                    texttype: TextInputType.number,
                                    actiontype: TextInputAction.done,
                                    lenght: 2,
                                    controller: discountcontroller,
                                    key: discountkey,
                                    onSubmit: (x) {})),
                              ),
                              Text(
                                '%\n',
                                style: TextStyle(
                                    color: Colors.orange, fontSize: iconsize),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  activity(File? imagefile) {
    Size screensize = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.fromLTRB(3, 8, 0, 8),
      child: Container(
        width: screensize.height / 5.8,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20), border: Border.all()),
        child: imagefile == null
            ? Icon(Icons.add_a_photo_outlined, size: 35)
            : Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                        image: FileImage(imagefile), fit: BoxFit.fill)),
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () {
                    imgs.remove(imagefile);
                    setState(() {});
                  },
                  icon: Icon(Icons.cancel,
                      color: Colors.white, size: iconSize(screensize.height)),
                ),
              ),
      ),
    );
  }

  pickimg() async {
    XFile? img = await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {
      if (img != null) {
        File imagefile = File(img.path);
        imgs.add(imagefile);
      }
    });
  }

  requst() {
    Size screensize = MediaQuery.of(context).size;
    companycontroller controller = BlocProvider.of<companycontroller>(context);
    bool notexsist =
        controller.requst.indexWhere((element) => element.userid == UserId) ==
            -1;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.theater_comedy_sharp,
              size: iconSize(screensize.height) * 2.8),
          Padding(
            padding: const EdgeInsets.only(left: 65, right: 65),
            child: Text(
              textAlign: TextAlign.center,
              'You can\'t add trip yet becouse you don\'t add company',
              style: TextStyle(fontSize: middletext(screensize.height) + 2),
            ),
          ),
          TextButton(
            onPressed: () {
              if (notexsist)
                controller.addrequsts(companymodel(
                    companyid: '',
                    userid: UserId,
                    username: FirebaseAuth.instance.currentUser!.displayName ==
                            null
                        ? 'None'
                        : '${FirebaseAuth.instance.currentUser!.displayName}'));
            },
            child: Text(notexsist ? 'Send Requst' : 'pending Requst',
                style: TextStyle(fontSize: middletext(screensize.height))),
          )
        ],
      ),
    );
  }

  resetpage() {
    tripnamecontroller.clear();
    pickedimage = null;
    airlinecontroller.clear();
    pickedimagelogo = null;
    traveltimecontroller.clear();
    timeoftravilcontroller.clear();
    descriptioncontroller.clear();
    travelhourcontroller.clear();
    arrivalhourcontroller.clear();
    imgs.clear();
    fromcontroller.clear();
    tocontroller.clear();
    passengerscontroller.clear();
    pricecontroller.clear();
    discountcontroller.clear();
    imagelogo.clear();
    tripimage.clear();
    finalimage.clear();
    setState(() {});
  }
}
