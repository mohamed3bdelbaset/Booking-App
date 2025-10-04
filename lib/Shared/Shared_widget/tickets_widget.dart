// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:second_project/Model/acebus_model.dart';
import 'package:second_project/Shared/Shared_screen/ticket_details.dart';
import 'package:second_project/Shared/Shared_themes/shared_color.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

// ignore: must_be_immutable
class Tickets_widget extends StatefulWidget {
  List<ticketsmodel> ticket;
  int index;
  Tickets_widget(this.ticket, this.index, {super.key});

  @override
  State<Tickets_widget> createState() => _Tickets_widgetState();
}

class _Tickets_widgetState extends State<Tickets_widget> {
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Column(
      children: [
        GestureDetector(
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => Ticket_details(widget.ticket[widget.index]))),
          child: Container(
            margin: EdgeInsets.fromLTRB(20, 50, 20, 0),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.fromLTRB(
                      20, screensize.height / 25, 10, screensize.height / 25),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey, //New
                        blurRadius: 2.0,
                        offset: Offset(0, 0),
                      )
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                              '${widget.ticket[widget.index].Timeofarrival}\n\n',
                              style: TextStyle(fontSize: textmiddlefont)),
                          Text('${widget.ticket[widget.index].Traveltime}',
                              style: TextStyle(fontSize: textmiddlefont)),
                        ],
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('${widget.ticket[widget.index].From}\n\n',
                              style: TextStyle(fontSize: textmiddlefont)),
                          Text('${widget.ticket[widget.index].To}',
                              style: TextStyle(fontSize: textmiddlefont))
                        ],
                      ),
                      (widget.ticket[widget.index].Price <= 20)
                          ? Container(
                              height: iconsize * 1.5,
                              width: iconsize * 1.5,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Sharedcolors.orangecolor),
                              child: Icon(Icons.money_off_csred_outlined,
                                  color: Colors.white, size: iconsize),
                            )
                          : SizedBox(width: iconsize * 1.8),
                      Container(
                        height: iconsize * 3.3,
                        width: iconsize * 3.3,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Sharedcolors.suborange),
                        alignment: Alignment.center,
                        child: Text('\$${widget.ticket[widget.index].Price}',
                            style: TextStyle(
                                color: Colors.white, fontSize: textlargefont)),
                      )
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 10),
                  padding: EdgeInsets.all(screensize.height / 60),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey, //New
                        blurRadius: 2.0,
                        offset: Offset(0, 0),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Text('${widget.ticket[widget.index].Distance} KM  ',
                          style: TextStyle(fontSize: textmiddlefont)),
                      Icon(Icons.social_distance, size: iconsize),
                      Spacer(),
                      Icon(Icons.circle_outlined, size: iconsize),
                      Text(
                        '  Travel time is ${widget.ticket[widget.index].Durationoftravel} H',
                        style: TextStyle(fontSize: textmiddlefont),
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
}
