import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Controller/categery_controller.dart';
import 'package:second_project/States/category_states.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Shared/Shared_widget/tickets_widget.dart';

// ignore: must_be_immutable
class Filter_screen extends StatefulWidget {
  String appbartitle;
  Filter_screen(this.appbartitle, {super.key});

  @override
  State<Filter_screen> createState() => _Filter_screenState();
}

class _Filter_screenState extends State<Filter_screen> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    categerycontroller controller =
        BlocProvider.of<categerycontroller>(context);
    return RefreshIndicator(
      onRefresh: () {
        return BlocProvider.of<ticketscontroller>(context).getTickets();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          iconTheme: IconThemeData(size: iconsize),
          title: Text(widget.appbartitle,
              style: TextStyle(fontSize: textlargefont)),
          actions: [
            PopupMenuButton(
              icon: Icon(Icons.sort, size: iconsize),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              onSelected: (value) {
                setState(() {
                  widget.appbartitle = value;
                  for (int i = 0; i < controller.categeries.length; i++) {
                    if (value == controller.categeries[i].categeryname) {
                      controller.filter(controller.categeries[i],
                          BlocProvider.of<ticketscontroller>(context).tickets);
                      break;
                    }
                  }
                });
              },
              itemBuilder: (context) => <PopupMenuEntry<String>>[
                for (int i = 0; i < controller.categeries.length; i++)
                  PopupMenuItem(
                    child: Text('${controller.categeries[i].categeryname}'),
                    value: '${controller.categeries[i].categeryname}',
                  )
              ],
            )
          ],
        ),
        body: BlocBuilder<categerycontroller, categerystates>(
          builder: (context, state) {
            if (state is getfiltercategeriesloadingstates) {
              return Center(child: CircularProgressIndicator());
            } else if (controller.filtercategery.isEmpty) {
              return Center(
                  child: Text('This category is Empty',
                      style: TextStyle(
                          color: Colors.black, fontSize: textlargefont)));
            } else {
              return Container(
                height: screensize.height,
                child: ListView.builder(
                  itemCount: controller.filtercategery.length,
                  itemBuilder: (context, index) =>
                      Tickets_widget(controller.filtercategery, index),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
