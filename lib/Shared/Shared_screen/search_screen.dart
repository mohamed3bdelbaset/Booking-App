import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Shared/Shared_screen/travel_details.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/States/discover_state.dart';
import 'package:second_project/Shared/Shared_widget/responsive_widget.dart';

// ignore: must_be_immutable
class Search_screen extends StatefulWidget {
  String appbartitle;
  String firststep;
  String secondstep;
  String datestep;
  Search_screen(
      this.appbartitle, this.firststep, this.secondstep, this.datestep,
      {super.key});

  @override
  State<Search_screen> createState() => _Search_screenState();
}

class _Search_screenState extends State<Search_screen> {
  @override
  void initState() {
    BlocProvider.of<Tripcontroller>(context)
        .searchtrip(widget.firststep, widget.secondstep, widget.datestep);
    super.initState();
  }

  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    Tripcontroller controller = BlocProvider.of<Tripcontroller>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        title:
            Text(widget.appbartitle, style: TextStyle(fontSize: textlargefont)),
      ),
      floatingActionButton: BlocBuilder<Tripcontroller, Tripstates>(
        builder: (context, state) {
          if (controller.elsesearch.isNotEmpty) {
            return Container(
              height: screensize.height / 11,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('      Else times:',
                      style: TextStyle(fontSize: textlargefont)),
                  Container(
                    height: screensize.height / 20,
                    margin: EdgeInsets.only(left: 35, right: 10, top: 5),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.elsesearch.length,
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: TextButton(
                          style: TextButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  side: BorderSide())),
                          onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Travel_details(
                                      controller.elsesearch[index]))),
                          child: Text(
                              ' ${controller.elsesearch[index].Traveltime} ',
                              style: TextStyle(fontSize: textmiddlefont)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return SizedBox();
          }
        },
      ),
      body: BlocBuilder<Tripcontroller, Tripstates>(
        builder: (context, state) {
          if (state is searchtriploadingstate) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (state is searchtripErrorstate) {
            return Center(
                child: Text('Some thing went wrong',
                    style: TextStyle(
                        color: Colors.red, fontSize: textmiddlefont)));
          } else if (controller.search.isEmpty) {
            return Center(
                child: Text('\n"No result found"',
                    style: TextStyle(fontSize: textmiddlefont)));
          } else {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: controller.search.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    Travel_details(controller.search[index]))),
                        child: Container(
                          height: screensize.height / 3,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: DecorationImage(
                                  image: NetworkImage(
                                      controller.search[index].tripimage[0]),
                                  fit: BoxFit.fill)),
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: screensize.height / 20,
                            width: screensize.width / 1.2,
                            margin: EdgeInsets.only(bottom: 10.0),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10)),
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${controller.search[index].tripName}',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                    '${controller.search[index].tripfrom},${controller.search[index].tripto}')
                              ],
                            ),
                          ),
                        ),
                      ),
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
}
