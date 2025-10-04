import 'package:flutter/material.dart';

class Activity_screen extends StatefulWidget {
  const Activity_screen({super.key});

  @override
  State<Activity_screen> createState() => _Activity_screenState();
}

class _Activity_screenState extends State<Activity_screen> {
  bool act1 = false;
  bool act2 = false;
  bool act3 = false;
  List<Map<String, dynamic>> acti = [
    {
      'day': ['Day 1', 'Day 2', 'Day 3'],
      'date': ['Nov 7', 'Nov 8', 'Nov 9']
    }
  ];
  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        centerTitle: true,
        title: Text('Trip Activities',
            style: TextStyle(
                color: Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.bold)),
        leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back_ios, size: 30, color: Colors.blue)),
      ),
      body: ListView(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Container(
                  width: screensize.width / 1.5,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                          onPressed: () {
                            setState(() {
                              act1 = false;
                              act2 = false;
                              act3 = false;
                            });
                          },
                          style: TextButton.styleFrom(
                              backgroundColor:
                                  act1 ? Colors.white : Colors.blue,
                              elevation: 3.0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(color: Colors.blue)),
                              fixedSize: Size(screensize.width / 5,
                                  screensize.height / 22)),
                          child: Text(
                            'island',
                            style: TextStyle(
                                color: act1 ? Colors.black : Colors.white,
                                fontSize: 20),
                          )),
                      TextButton(
                          onPressed: () {
                            setState(() {
                              act1 = true;
                              act2 = true;
                              act3 = false;
                            });
                          },
                          style: TextButton.styleFrom(
                              backgroundColor:
                                  !act2 ? Colors.white : Colors.blue,
                              elevation: 3.0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(color: Colors.blue)),
                              fixedSize: Size(screensize.width / 5,
                                  screensize.height / 22)),
                          child: Text(
                            'Beach',
                            style: TextStyle(
                                color: !act2 ? Colors.black : Colors.white,
                                fontSize: 20),
                          )),
                      TextButton(
                          onPressed: () {
                            setState(() {
                              act1 = true;
                              act2 = false;
                              act3 = true;
                            });
                          },
                          style: TextButton.styleFrom(
                              backgroundColor:
                                  !act3 ? Colors.white : Colors.blue,
                              elevation: 3.0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(color: Colors.blue)),
                              fixedSize: Size(screensize.width / 5,
                                  screensize.height / 22)),
                          child: Text(
                            'Resort',
                            style: TextStyle(
                                color: !act3 ? Colors.black : Colors.white,
                                fontSize: 20),
                          )),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Container(
                  width: screensize.width / 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                          onPressed: () {},
                          child: Column(
                            children: [
                              Text(
                                'Day 1',
                                style: TextStyle(
                                    color: Colors.black, fontSize: 23),
                              ),
                              Text(
                                'Nov 7',
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 18),
                              ),
                            ],
                          )),
                      TextButton(
                          onPressed: () {},
                          child: Column(
                            children: [
                              Text(
                                'Day 2',
                                style: TextStyle(
                                    color: Colors.black, fontSize: 23),
                              ),
                              Text(
                                'Nov 8',
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 18),
                              ),
                            ],
                          )),
                      TextButton(
                          onPressed: () {},
                          child: Column(
                            children: [
                              Text(
                                'Day 3',
                                style: TextStyle(
                                    color: Colors.black, fontSize: 23),
                              ),
                              Text(
                                'Nov 9',
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 15),
                              ),
                            ],
                          )),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 50.0),
                child: Row(
                  children: [
                    Container(
                      height: screensize.height / 1.3,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 38),
                            child: Text('10:00 am   '),
                          ),
                          tap('11:00 am   '),
                          tap('01:00 pm   '),
                          tap('02:30 pm   '),
                          tap('04:00 pm   '),
                          tap('06:00 pm   ')
                        ],
                      ),
                    ),
                    Container(
                      height: screensize.height / 1.3,
                      width: screensize.width / 1.2,
                      //   child: AnotherStepper(
                      //       activeIndex: 2,
                      //       inverted: false,
                      //       stepperList: [
                      //         SteperData('Growing Beach on Vaadhoo island'),
                      //         SteperData('explore the capital island Male'),
                      //         SteperData('Strofat Hulbumale Beach'),
                      //         SteperData('Surfing in the Maldives'),
                      //         SteperData('Take a Helicooter Tour of Maldives'),
                      //         SteperData('Party at Subsi'),
                      //       ],
                      //       stepperDirection: Axis.vertical),
                    )
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  tap(String data) {
    return Padding(
      padding: const EdgeInsets.only(top: 82),
      child: Text(
        data,
        style: TextStyle(color: Colors.black, fontSize: 15),
      ),
    );
  }

  // SteperData(String Text) {
  //   return StepperData(
  //       title: StepperText(Text, textStyle: TextStyle(fontSize: 20)));
  // }
}
