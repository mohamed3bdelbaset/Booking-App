import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/discover_widget.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

// ignore: must_be_immutable
class Discover_screen extends StatefulWidget {
  bool clearsearch;
  Discover_screen({this.clearsearch = true, super.key});

  @override
  State<Discover_screen> createState() => _Discover_screenState();
}

class _Discover_screenState extends State<Discover_screen> {
  TextEditingController searchcontroller = TextEditingController();
  bool issearch = false;
  @override
  void initState() {
    if (widget.clearsearch)
      BlocProvider.of<Tripcontroller>(context).search.clear();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    Tripcontroller controller = BlocProvider.of<Tripcontroller>(context);
    return GestureDetector(
      onTap: () {
        issearch = false;
        setState(() {});
      },
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(size: iconsize),
          title: Text('Discover new places',
              style: TextStyle(fontSize: textlargefont)),
        ),
        floatingActionButtonLocation: issearch == false
            ? FloatingActionButtonLocation.startFloat
            : FloatingActionButtonLocation.centerFloat,
        floatingActionButton: issearch == false
            ? TextButton(
                style: TextButton.styleFrom(
                    backgroundColor: Colors.grey,
                    elevation: 3.0,
                    fixedSize:
                        Size(screensize.width / 5, screensize.height / 20),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0))),
                onPressed: () {
                  issearch = true;
                  setState(() {});
                },
                child: Icon(Icons.search, color: Colors.white, size: iconsize),
              )
            : Container(
                height: screensize.height / 18,
                margin: EdgeInsets.only(left: 15, right: 15),
                child: Custom_filed(fieldmodel(
                  hinttext: 'Search AceBus',
                  icon: Icons.search,
                  actiontype: TextInputAction.done,
                  controller: searchcontroller,
                  onSubmit: (x) {
                    controller.discoversearch(searchcontroller.text.trim());
                  },
                )),
              ),
        body: body(),
      ),
    );
  }

  body() {
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    Tripcontroller controller = BlocProvider.of<Tripcontroller>(context);
    if (searchcontroller.text.isNotEmpty && controller.search.isEmpty) {
      return Center(
          child: Text('No result found for ${searchcontroller.text}',
              style: TextStyle(fontSize: textlargefont)));
    } else if (controller.search.isEmpty && searchcontroller.text.isEmpty) {
      return Discover_widget(false, controller.trip);
    } else {
      return ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: controller.search.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.all(5.0),
          child: Discover_widget(false, controller.search),
        ),
      );
    }
  }
}
