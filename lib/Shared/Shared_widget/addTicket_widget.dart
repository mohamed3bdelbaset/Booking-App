import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Model/acebus_model.dart';
import 'package:second_project/Controller/categery_controller.dart';
import 'package:second_project/Shared/Shared_themes/config.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';
import 'package:second_project/Shared/Shared_widget/time_widget.dart';

class AddTicket extends StatefulWidget {
  const AddTicket({super.key});

  @override
  State<AddTicket> createState() => _AddTicketState();
}

class _AddTicketState extends State<AddTicket> {
  TextEditingController daycontroller = TextEditingController();
  TextEditingController fromcontroller = TextEditingController();
  TextEditingController tocontroller = TextEditingController();
  TextEditingController distancecontroller = TextEditingController();
  TextEditingController durationcontroller = TextEditingController();
  TextEditingController traveltimecontroller = TextEditingController();
  TextEditingController timeofarrivalcontroller = TextEditingController();
  TextEditingController pricecontroller = TextEditingController();

  GlobalKey<FormState> daykey = GlobalKey<FormState>();
  GlobalKey<FormState> fromkey = GlobalKey<FormState>();
  GlobalKey<FormState> tokey = GlobalKey<FormState>();
  GlobalKey<FormState> distancekey = GlobalKey<FormState>();
  GlobalKey<FormState> durationkey = GlobalKey<FormState>();
  GlobalKey<FormState> traveltimekey = GlobalKey<FormState>();
  GlobalKey<FormState> timeofarrivalkey = GlobalKey<FormState>();
  GlobalKey<FormState> pricekey = GlobalKey<FormState>();

  GlobalKey<FormState> _formstate = GlobalKey<FormState>();

  String transportation = '';
  bool oneway = true;
  bool transportationempty = false;
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    return SizedBox(
      height: ticket_screenaddsection(screensize.height),
      child: Form(
        key: _formstate,
        child: Padding(
          padding: EdgeInsets.only(left: 10, right: 10),
          child: screensize.height < 732.0
              ? Column(
                  children: [
                    titlesecion(screensize),
                    Container(
                      height: screensize.height / 1.1,
                      child: ListView(
                        physics: ClampingScrollPhysics(),
                        children: [
                          ticketdaysection(screensize),
                          timesection(screensize),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Custom_filed(fieldmodel(
                                hinttext: 'Distance by Km',
                                texttype: TextInputType.number,
                                actiontype: TextInputAction.next,
                                controller: distancecontroller,
                                key: distancekey,
                                lenght: 3,
                                onSubmit: (x) {})),
                          ),
                          Custom_filed(fieldmodel(
                              hinttext: 'Travel time by Hours',
                              texttype: TextInputType.number,
                              actiontype: TextInputAction.next,
                              controller: durationcontroller,
                              key: durationkey,
                              lenght: 3,
                              onSubmit: (x) {})),
                          fromtosection(screensize),
                          pricesection(screensize),
                          transportationsection(screensize),
                          addButton(screensize)
                        ],
                      ),
                    ),
                  ],
                )
              : Column(
                  children: [
                    titlesecion(screensize),
                    ticketdaysection(screensize),
                    timesection(screensize),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Custom_filed(fieldmodel(
                          hinttext: 'Distance by Km',
                          texttype: TextInputType.number,
                          actiontype: TextInputAction.next,
                          controller: distancecontroller,
                          key: distancekey,
                          lenght: 3,
                          onSubmit: (x) {})),
                    ),
                    Custom_filed(fieldmodel(
                        hinttext: 'Duration time by Hours',
                        texttype: TextInputType.number,
                        actiontype: TextInputAction.next,
                        controller: durationcontroller,
                        key: durationkey,
                        lenght: 2,
                        onSubmit: (x) {})),
                    fromtosection(screensize),
                    pricesection(screensize),
                    transportationsection(screensize),
                    addButton(screensize)
                  ],
                ),
        ),
      ),
    );
  }

  titlesecion(Size screensize) {
    return SafeArea(
      top: true,
      child: ListTile(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.close, size: iconSize(screensize.height)),
        ),
        title: Text('Add Ticket',
            style: TextStyle(
                fontSize: largetext(screensize.height),
                fontWeight: FontWeight.bold)),
      ),
    );
  }

  ticketdaysection(Size screensize) {
    return TextButton(
      style: TextButton.styleFrom(fixedSize: Size(screensize.width, 80)),
      onPressed: () async {
        DateTime? date = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(Duration(days: 720)));
        setState(() {
          if (date != null) {
            daycontroller.text = date.toString().substring(0, 10);
          }
        });
      },
      child: Custom_filed(fieldmodel(
        hinttext: 'Time of arrival',
        texttype: TextInputType.text,
        actiontype: TextInputAction.next,
        controller: daycontroller,
        key: daykey,
        icon: Icons.calendar_today,
        enabled: false,
        onSubmit: (x) {},
      )),
    );
  }

  fromtosection(Size screensize) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 80,
            width: screensize.width / 2.15,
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
            width: screensize.width / 2.15,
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
    );
  }

  timesection(Size screensize) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Time_widget('Travel Hour', traveltimecontroller, traveltimekey),
          Time_widget(
              'Arrival Hour', timeofarrivalcontroller, timeofarrivalkey),
        ],
      ),
    );
  }

  pricesection(Size screensize) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: screensize.width / 1.15,
          child: Custom_filed(fieldmodel(
              hinttext: 'Price',
              texttype: TextInputType.numberWithOptions(decimal: true),
              actiontype: TextInputAction.done,
              controller: pricecontroller,
              key: pricekey,
              onSubmit: (x) {})),
        ),
        Text(
          '\$ ',
          style: TextStyle(
              color: Colors.amber, fontSize: largetext(screensize.height) + 5),
        )
      ],
    );
  }

  transportationsection(Size screensize) {
    return Row(
      children: [
        Expanded(
          child: ListTile(
            title: Text(
              'Select transportation',
              style: TextStyle(fontSize: middletext(screensize.height)),
            ),
            subtitle: transportationempty
                ? Text('You shoud select Transportation',
                    style: TextStyle(
                        color: Colors.red,
                        fontSize: smalltext(screensize.height)))
                : Text('${transportation}',
                    style: TextStyle(fontSize: middletext(screensize.height))),
            trailing: PopupMenuButton(
              elevation: 3.0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              icon: Icon(Icons.arrow_drop_down),
              iconSize: iconSize(screensize.height),
              onSelected: (value) {
                transportationempty = false;
                transportation = value;
                setState(() {});
              },
              itemBuilder: (context) => <PopupMenuEntry>[
                for (int i = 1;
                    i <
                        BlocProvider.of<categerycontroller>(context)
                            .categeries
                            .length;
                    i++)
                  PopupMenuItem(
                      value: BlocProvider.of<categerycontroller>(context)
                          .categeries[i]
                          .categeryname,
                      child: Text(
                          '${BlocProvider.of<categerycontroller>(context).categeries[i].categeryname}'))
              ],
            ),
          ),
        ),
        IconButton(
          onPressed: () {
            oneway = !oneway;
            setState(() {});
          },
          icon: Icon(oneway ? Icons.arrow_upward_sharp : Icons.compare_arrows,
              size: iconSize(screensize.height)),
        )
      ],
    );
  }

  addButton(Size screensize) {
    return Column(
      children: [
        TextButton(
          style: TextButton.styleFrom(
              backgroundColor: Colors.black,
              elevation: 3.0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              fixedSize: Size(screensize.width / 1.5, 40)),
          onPressed: () {
            if (!_formstate.currentState!.validate()) {
            } else if (transportation.isEmpty) {
              transportationempty = true;
              setState(() {});
            } else if (DateTime.parse(daycontroller.text)
                .isBefore(DateTime.now().add(Duration(days: 5)))) {
              Navigator.pop(context);
              alert_widget(
                  'To add a ticket, the travel time must be greater than 5 days. To add a change of ticket date',
                  Icons.error_outline,
                  context);
            } else {
              BlocProvider.of<ticketscontroller>(context)
                  .addTickets(ticketsmodel(
                      User: UserId,
                      ticketid: '',
                      Distance: distancecontroller.text,
                      Durationoftravel: double.parse(durationcontroller.text),
                      From: fromcontroller.text,
                      Price: double.parse(pricecontroller.text),
                      Timeofarrival: timeofarrivalcontroller.text,
                      To: tocontroller.text,
                      Traveltime: traveltimecontroller.text,
                      transportation: transportation,
                      day: daycontroller.text,
                      oneway: oneway))
                  .then((value) => Navigator.pop(context))
                  .whenComplete(() {
                daycontroller.clear();
                traveltimecontroller.clear();
                timeofarrivalcontroller.clear();
                distancecontroller.clear();
                durationcontroller.clear();
                fromcontroller.clear();
                tocontroller.clear();
                pricecontroller.clear();
                transportation = '';
                oneway = true;
                setState(() {});
              });
              alert_widget(
                  'Add your Ticket is process success can see it in your tickets ',
                  Icons.done,
                  context);
            }
          },
          child: Text(
            'Add Ticket',
            style: TextStyle(
                color: Colors.white, fontSize: middletext(screensize.height)),
          ),
        ),
      ],
    );
  }
}
