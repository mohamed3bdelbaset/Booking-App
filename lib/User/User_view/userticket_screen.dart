import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/States/acebus_states.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Shared/Shared_widget/tickets_widget.dart';

class Userticket_screen extends StatefulWidget {
  const Userticket_screen({super.key});

  @override
  State<Userticket_screen> createState() => _Userticket_screenState();
}

class _Userticket_screenState extends State<Userticket_screen> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title: Text('Your Ticket', style: TextStyle(fontSize: textlargefont)),
      ),
      body: BlocBuilder<ticketscontroller, Ticketsstates>(
        builder: (context, state) {
          ticketscontroller controller =
              BlocProvider.of<ticketscontroller>(context);
          if (state is GetTicketslodingstate) {
            return Center(child: CircularProgressIndicator());
          } else if (controller.usertickets.isEmpty) {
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
                  child: Text('You haven\'t made any Tickets',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: textlargefont * 1.4,
                          fontWeight: FontWeight.w600)),
                ),
                Text('When you create a tickets, it\'ll show up here',
                    style:
                        TextStyle(color: Colors.grey, fontSize: textmiddlefont))
              ],
            );
          } else {
            return ListView.builder(
                itemCount: controller.usertickets.length,
                itemBuilder: (context, index) =>
                    Tickets_widget(controller.usertickets, index));
          }
        },
      ),
    );
  }
}
