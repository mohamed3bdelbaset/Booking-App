import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Model/discover_model.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Shared/Shared_widget/time_widget.dart';
import 'package:second_project/Controller/storge_controller.dart';

// ignore: must_be_immutable
class Edit_scrren extends StatefulWidget {
  tripmodel trip;
  Edit_scrren(this.trip, {super.key});

  @override
  State<Edit_scrren> createState() => _Edit_scrrenState();
}

class _Edit_scrrenState extends State<Edit_scrren> {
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
  List<String> link = [];
  List<String> imagelogo = [];
  int? time;
  @override
  void initState() {
    BlocProvider.of<Tripcontroller>(context).prepareeditscreen(widget.trip);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Tripcontroller controller = BlocProvider.of<Tripcontroller>(context);
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title:
            Text('Edit your trip', style: TextStyle(fontSize: textlargefont)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: TextButton(
        onPressed: () async {
          if (!_formstate.currentState!.validate()) {
            alert_widget('some Field Requird', Icons.error_outline, context);
          } else {
            if (imagelogo.isNotEmpty) widget.trip.Airlineimage = imagelogo.last;
            if (link.isNotEmpty) widget.trip.tripimage[0] = link.last;
            widget.trip.Airlinename =
                controller.edittripmodel!.airlinecontroller.text;
            widget.trip.Availablepassengers =
                int.parse(controller.edittripmodel!.passengerscontroller.text);
            widget.trip.Traveltime =
                controller.edittripmodel!.traveltimecontroller.text;
            widget.trip.timeofarrival =
                controller.edittripmodel!.timeoftravilcontroller.text;
            widget.trip.tripfrom =
                controller.edittripmodel!.fromcontroller.text;
            widget.trip.tripto = controller.edittripmodel!.tocontroller.text;
            widget.trip.tripName =
                controller.edittripmodel!.tripnamecontroller.text;
            widget.trip.tripdiscount =
                int.parse(controller.edittripmodel!.discountcontroller.text);
            widget.trip.tripdescription =
                controller.edittripmodel!.descriptioncontroller.text;
            widget.trip.Arrivalhour =
                controller.edittripmodel!.arrivalhourcontroller.text;
            widget.trip.Travelhour =
                controller.edittripmodel!.travelhourcontroller.text;
            widget.trip.tripprice =
                double.parse(controller.edittripmodel!.pricecontroller.text);
            await controller
                .edittrip(widget.trip)
                .then((value) => Navigator.pop(context))
                .whenComplete(() => alert_widget(
                    'Edit your Trip is process success can see it in your trips ',
                    Icons.edit,
                    context));
          }
        },
        style: TextButton.styleFrom(
            backgroundColor: Colors.blueGrey,
            elevation: 10.0,
            fixedSize: Size(screensize.width / 1.5, screensize.height / 20),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10))),
        child: Text('Submit',
            style: TextStyle(color: Colors.white, fontSize: textlargefont)),
      ),
      body: Form(
        key: _formstate,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 25),
              child: Container(
                height: screensize.height / 3,
                width: screensize.width / 1.030,
                decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.only(bottomLeft: Radius.circular(30)),
                    border: Border.all()),
                child: Center(
                    child: InkWell(
                  onTap: () async {
                    XFile? img = await ImagePicker()
                        .pickImage(source: ImageSource.gallery);
                    setState(() {
                      if (img != null) {
                        pickedimage = File(img.path);
                        storgecontroller().uploadimage(pickedimage!, link);
                      }
                    });
                  },
                  child: pickedimage == null
                      ? Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(30)),
                              image: DecorationImage(
                                  image: NetworkImage(widget.trip.tripimage[0]),
                                  fit: BoxFit.fill)),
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
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 10.0),
              child: Custom_filed(fieldmodel(
                  hinttext: 'trip name',
                  texttype: TextInputType.text,
                  actiontype: TextInputAction.next,
                  controller: controller.edittripmodel!.tripnamecontroller,
                  key: namekey,
                  onSubmit: (x) {})),
            ),
            Row(
              children: [
                Container(
                  width: screensize.width / 1.2,
                  margin: EdgeInsets.only(right: 10.0, left: 10.0),
                  child: Custom_filed(fieldmodel(
                      hinttext: 'airline',
                      texttype: TextInputType.text,
                      actiontype: TextInputAction.next,
                      controller: controller.edittripmodel!.airlinecontroller,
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
                        storgecontroller()
                            .uploadimage(pickedimagelogo!, imagelogo);
                      }
                    });
                  },
                  child: Container(
                    height: screensize.height / 22,
                    width: screensize.height / 22,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: pickedimagelogo == null
                            ? DecorationImage(
                                image: NetworkImage(widget.trip.Airlineimage),
                                fit: BoxFit.fill)
                            : DecorationImage(
                                image: FileImage(pickedimagelogo!),
                                fit: BoxFit.fill)),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
                        fixedSize: Size(screensize.width / 2.12, 80)),
                    onPressed: () async {
                      DateTime? date = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(Duration(days: 720)));
                      setState(() {
                        if (date != null) {
                          controller.edittripmodel!.traveltimecontroller.text =
                              date.toString().substring(0, 10);
                        }
                      });
                    },
                    child: Custom_filed(fieldmodel(
                      hinttext: 'Travel time',
                      texttype: TextInputType.text,
                      actiontype: TextInputAction.next,
                      controller:
                          controller.edittripmodel!.traveltimecontroller,
                      key: traveltimekey,
                      enabled: false,
                      onSubmit: (x) {},
                    )),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                        fixedSize: Size(screensize.width / 2.12, 80)),
                    onPressed: () async {
                      DateTime? date = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime.now().add(Duration(days: 720)));
                      setState(() {
                        if (date != null) {
                          controller.edittripmodel!.timeoftravilcontroller
                              .text = date.toString().substring(0, 10);
                        }
                      });
                    },
                    child: Custom_filed(fieldmodel(
                      hinttext: 'Time of arrival',
                      texttype: TextInputType.text,
                      actiontype: TextInputAction.next,
                      controller:
                          controller.edittripmodel!.timeoftravilcontroller,
                      key: timeoftravelkey,
                      enabled: false,
                      onSubmit: (x) {},
                    )),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 10.0),
              child: Custom_filed(fieldmodel(
                  hinttext: 'trip description',
                  texttype: TextInputType.text,
                  actiontype: TextInputAction.next,
                  controller: controller.edittripmodel!.descriptioncontroller,
                  key: descriptionkey,
                  onSubmit: (x) {})),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Time_widget(
                    'Travel Hour',
                    controller.edittripmodel!.travelhourcontroller,
                    travelhourkey),
                Time_widget(
                    'Arrival Hour',
                    controller.edittripmodel!.arrivalhourcontroller,
                    arrivalhourkey)
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 80,
                    width: screensize.width / 2.3,
                    child: Custom_filed(fieldmodel(
                        hinttext: 'From',
                        texttype: TextInputType.text,
                        actiontype: TextInputAction.next,
                        controller: controller.edittripmodel!.fromcontroller,
                        key: fromkey,
                        onSubmit: (x) {})),
                  ),
                  Container(
                    height: 80,
                    width: screensize.width / 2.3,
                    child: Custom_filed(fieldmodel(
                        hinttext: 'To',
                        texttype: TextInputType.text,
                        actiontype: TextInputAction.next,
                        controller: controller.edittripmodel!.tocontroller,
                        key: tokey,
                        onSubmit: (x) {})),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10.0, right: 10.0),
              child: Custom_filed(fieldmodel(
                  hinttext: 'Available passengers',
                  texttype: TextInputType.number,
                  actiontype: TextInputAction.next,
                  lenght: 3,
                  controller: controller.edittripmodel!.passengerscontroller,
                  key: passengerskey,
                  onSubmit: (x) {})),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10.0, 10.0, 10.0, 100.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 80,
                    width: screensize.width / 2.7,
                    child: Custom_filed(fieldmodel(
                        hinttext: 'Price',
                        texttype: TextInputType.number,
                        actiontype: TextInputAction.next,
                        controller: controller.edittripmodel!.pricecontroller,
                        key: pricekey,
                        onSubmit: (x) {})),
                  ),
                  Text('\$\n',
                      style:
                          TextStyle(color: Colors.orange, fontSize: iconsize)),
                  Container(
                    height: 80,
                    width: screensize.width / 2.7,
                    child: Custom_filed(fieldmodel(
                        hinttext: 'Discount',
                        texttype: TextInputType.number,
                        actiontype: TextInputAction.done,
                        lenght: 2,
                        controller:
                            controller.edittripmodel!.discountcontroller,
                        key: discountkey,
                        onSubmit: (x) {})),
                  ),
                  Text(
                    '%\n',
                    style: TextStyle(color: Colors.orange, fontSize: iconsize),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
