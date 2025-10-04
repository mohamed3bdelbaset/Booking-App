import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:second_project/Model/acebus_model.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:syncfusion_flutter_barcodes/barcodes.dart';

// ignore: must_be_immutable
class Ticket_details extends StatefulWidget {
  ticketsmodel ticket;
  Ticket_details(this.ticket, {super.key});

  @override
  State<Ticket_details> createState() => _Ticket_detailsState();
}

class _Ticket_detailsState extends State<Ticket_details> {
  List<Map<String, dynamic>> lineway = [
    {
      'Train': 'assets/train.jpg',
      'Taxi': 'assets/taxi.jpg',
      'Bus': 'assets/bus.jpg',
      'Plane': 'assets/plane.jpg'
    },
  ];
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title:
            Text('Ticket details', style: TextStyle(fontSize: textlargefont)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: widget.ticket.User != UserId
          ? InkWell(
              onTap: () {
                if (!expire())
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      title: Text('Are you sure buy Ticket ?',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: textmiddlefont)),
                      actionsPadding: EdgeInsets.zero,
                      actions: [
                        TextButton(
                          style: TextButton.styleFrom(
                              fixedSize: Size(
                                  screensize.width, screensize.height / 22)),
                          onPressed: () {},
                          child: Text('Buy Ticket',
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: textmiddlefont)),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                              fixedSize: Size(
                                  screensize.width, screensize.height / 22)),
                          onPressed: () => Navigator.pop(context),
                          child: Text('Cancel',
                              style: TextStyle(
                                  color: Colors.red, fontSize: textmiddlefont)),
                        ),
                      ],
                    ),
                  );
              },
              child: Container(
                  height: screensize.height / 18,
                  width: screensize.width / 1.2,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.blueGrey),
                  alignment: Alignment.center,
                  child: Text('Buy Ticket  ${widget.ticket.Price} \$',
                      style: TextStyle(
                          color: Colors.white, fontSize: textlargefont))))
          : SizedBox(),
      body: ListView(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: screensize.height <= 732.0
                    ? screensize.height / 2.3
                    : screensize.height / 2.7,
                width: screensize.width / 4,
                padding: EdgeInsets.only(top: 40),
                margin: EdgeInsets.only(left: 20),
                decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.circular(15)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (Map i in lineway)
                      CircleAvatar(
                        backgroundImage:
                            AssetImage(i[widget.ticket.transportation]),
                        maxRadius: logoresponsiveIntroductory_screenheight(
                                screensize.height) -
                            15,
                        minRadius: logoresponsiveIntroductory_screenheight(
                                screensize.height) -
                            15,
                      ),
                    Text('\n${widget.ticket.transportation}',
                        style: TextStyle(
                            color: Colors.white70, fontSize: textmiddlefont)),
                    Text('Ticket Price',
                        style: TextStyle(
                            color: Colors.white, fontSize: textmiddlefont)),
                    Text('\n ${widget.ticket.Price} \$\n',
                        style: TextStyle(
                            color: Colors.white, fontSize: textlargefont)),
                    Icon(
                        widget.ticket.oneway
                            ? Icons.arrow_right_alt
                            : Icons.compare_arrows,
                        color: Colors.white,
                        size: iconSize(screensize.height)),
                    Text(widget.ticket.oneway ? 'One Way' : 'Return',
                        style: TextStyle(
                            color: Colors.white, fontSize: textmiddlefont))
                  ],
                ),
              ),
              Container(
                height: screensize.width / 3,
                width: screensize.width / 3,
                margin: EdgeInsets.all(20),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: NetworkImage(
                            'https://fvmstatic.s3.amazonaws.com/maps/m/WRLD-EPS-02-8001.png'),
                        fit: BoxFit.fill)),
              )
            ],
          ),
          if (expire())
            Text('"Expire Ticket"',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.red,
                    fontSize: textlargefont,
                    fontWeight: FontWeight.w700)),
          Container(
            height: screensize.height / 5,
            width: screensize.width / 1.05,
            margin: EdgeInsets.fromLTRB(5, 10, 5, 0),
            padding: EdgeInsets.only(left: 10, right: 10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey)),
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    textaddress('Travel distance', true, true),
                    textaddress('Travel Number', true, true),
                    textaddress('Travel from', true, true),
                    textaddress('Travel to', true, true),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 0, 10, 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      textaddress('${widget.ticket.Distance} KM', true, false),
                      textaddress('None', true, false),
                      textaddress('${widget.ticket.From}', false, false),
                      textaddress('${widget.ticket.To}', false, false),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    textaddress('Travel duration', false, true),
                    textaddress('Travel Time', false, true),
                    textaddress('Travel of arrivel', true, true),
                    textaddress('Day ', true, true)
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 10, 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      textaddress(
                          '${widget.ticket.Durationoftravel} H', true, false),
                      textaddress(
                          '   ${widget.ticket.Traveltime}', true, false),
                      textaddress(
                          '${widget.ticket.Timeofarrival}', false, false),
                      textaddress(
                          '${widget.ticket.day}  ${DateFormat('EEEE').format(DateTime.parse(widget.ticket.day)).substring(0, 3)}',
                          false,
                          false)
                    ],
                  ),
                )
              ],
            ),
          ),
          Container(
            height: screensize.height / 7.5,
            width: screensize.width / 1.05,
            margin: EdgeInsets.fromLTRB(5, 0, 5, 10),
            padding: EdgeInsets.fromLTRB(15, 10, 15, 0),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey)),
            child: Column(
              children: [
                Text('Boarding Pass\n',
                    style: TextStyle(fontSize: textlargefont)),
                Container(
                  height: 30,
                  width: screensize.width / 1.4,
                  child: SfBarcodeGenerator(
                      value: '${widget.ticket.ticketid}',
                      symbology: Code128A()),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  textaddress(String data, bool padding, bool title) {
    return Padding(
      padding: EdgeInsets.only(right: padding == true ? 25 : 0),
      child: Text(
        data,
        style: TextStyle(
            fontSize: title == true
                ? middletext(MediaQuery.of(context).size.height) - 2
                : smalltext(MediaQuery.of(context).size.height)),
      ),
    );
  }

  expire() {
    if (DateTime.now().isBefore(DateTime.parse(widget.ticket.day))) {
      return false;
    } else {
      return true;
    }
  }
}
