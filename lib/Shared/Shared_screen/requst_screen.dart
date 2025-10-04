import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Controller/company_controller.dart';
import 'package:second_project/Model/company_model.dart';
import 'package:second_project/States/company_states.dart';

class Requst_screen extends StatefulWidget {
  const Requst_screen({super.key});

  @override
  State<Requst_screen> createState() => _Requst_screenState();
}

class _Requst_screenState extends State<Requst_screen> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    companycontroller controller = BlocProvider.of<companycontroller>(context);
    return RefreshIndicator(
      onRefresh: () {
        return controller.getrequsts();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          iconTheme: IconThemeData(size: iconsize),
          centerTitle: true,
          title:
              Text('Company Requst', style: TextStyle(fontSize: textlargefont)),
        ),
        body: BlocBuilder<companycontroller, companystates>(
          builder: (context, state) {
            if (state is getRequstloadingstates) {
              return Center(child: CircularProgressIndicator.adaptive());
            } else if (controller.requst.isEmpty) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                      maxRadius: iconsize * 2.5,
                      minRadius: iconsize * 2.5,
                      backgroundColor: Colors.transparent,
                      backgroundImage: AssetImage('assets/emptylist.png')),
                  Padding(
                    padding: EdgeInsets.only(
                        left: screensize.width / 5,
                        right: screensize.width / 5,
                        bottom: 8),
                    child: Text('You haven\'t made any Requstes',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: textlargefont * 1.4,
                            fontWeight: FontWeight.w600)),
                  ),
                  Text('When you create a requstes, it\'ll show up here',
                      style: TextStyle(
                          color: Colors.grey, fontSize: textmiddlefont))
                ],
              );
            } else {
              return Container(
                height: screensize.height,
                child: ListView.builder(
                  itemCount: controller.requst.length,
                  itemBuilder: (context, index) => Container(
                    height: screensize.height / 6,
                    margin: EdgeInsets.fromLTRB(8, 0, 8, 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                            '${controller.requst[index].username} Want to make company to add trip\n',
                            style: TextStyle(fontSize: textmiddlefont)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 15),
                              child: TextButton(
                                style: TextButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    elevation: 3.0,
                                    fixedSize: Size(screensize.width / 3.5,
                                        screensize.height / 34),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8))),
                                onPressed: () {
                                  controller
                                      .deleterequsts(controller.requst[index]);
                                },
                                child: Text('Denied Requst',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: textmiddlefont)),
                              ),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  elevation: 3.0,
                                  fixedSize: Size(screensize.width / 3.5,
                                      screensize.height / 34),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8))),
                              onPressed: () {
                                controller
                                    .addcompany(companymodel(
                                        companyid: '',
                                        userid: controller.requst[index].userid,
                                        username:
                                            controller.requst[index].username))
                                    .whenComplete(() =>
                                        controller.deleterequsts(
                                            controller.requst[index]));
                              },
                              child: Text('Accept Requst',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: textmiddlefont)),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
