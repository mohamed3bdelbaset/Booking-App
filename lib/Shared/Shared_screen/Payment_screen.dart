import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Shared/Shared_widget/alert_widget.dart';
import 'package:second_project/Shared/Shared_widget/custom_field.dart';
import 'package:second_project/Controller/payment_controller.dart';
import 'package:second_project/Model/payment_model.dart';
import 'package:second_project/States/payment_states.dart';

import '../Shared_themes/config.dart';
import '../Shared_widget/responsive_widget.dart';

class Payment_screen extends StatefulWidget {
  const Payment_screen({super.key});

  @override
  State<Payment_screen> createState() => _Payment_screenState();
}

class _Payment_screenState extends State<Payment_screen> {
  TextEditingController cardnumbercontriller = TextEditingController();
  TextEditingController vailduntilcontriller = TextEditingController();
  TextEditingController cvvcontriller = TextEditingController();
  TextEditingController visablecontriller = TextEditingController();

  GlobalKey<FormState> cardnumberkey = GlobalKey<FormState>();
  GlobalKey<FormState> vailduntilkey = GlobalKey<FormState>();
  GlobalKey<FormState> cvvkey = GlobalKey<FormState>();

  GlobalKey<FormState> _formstate = GlobalKey<FormState>();

  bool isshow = false;
  bool password = false;

  @override
  Widget build(BuildContext context) {
    Size screensize = MediaQuery.of(context).size;
    double textlargefont = largetext(MediaQuery.of(context).size.height);
    double textmiddlefont = middletext(MediaQuery.of(context).size.height);
    double textsmallfont = smalltext(MediaQuery.of(context).size.height);
    double iconsize = iconSize(MediaQuery.of(context).size.height);
    paymentcontroller controller = BlocProvider.of<paymentcontroller>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: IconThemeData(size: iconsize),
        centerTitle: true,
        title:
            Text('Payment_method', style: TextStyle(fontSize: textlargefont)),
        actions: [
          if (controller.payment.isNotEmpty)
            IconButton(
              onPressed: () => showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  title: Text('Are you sure want to delete payment method?',
                      style: TextStyle(fontSize: textmiddlefont)),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: () async {
                          controller
                              .deletepayment(controller.payment.first)
                              .then((value) => Navigator.pop(context));
                        },
                        child: Text('Delete payment',
                            style: TextStyle(
                                color: Colors.red, fontSize: textmiddlefont)),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel',
                            style: TextStyle(
                                color: Colors.lightBlue,
                                fontSize: textmiddlefont)),
                      )
                    ],
                  ),
                ),
              ),
              icon: Icon(Icons.delete, size: iconsize),
            )
          else if (controller.payment.isEmpty && isshow == true)
            TextButton(
              onPressed: () {
                if (!_formstate.currentState!.validate()) {
                } else if (cardnumbercontriller.text.length != 16) {
                  alert_widget('You most complete field', Icons.edit, context);
                } else if (DateTime.now()
                    .isAfter(DateTime.parse(vailduntilcontriller.text))) {
                  alert_widget('The credit card is expired',
                      Icons.error_outline, context);
                } else {
                  paymentmodel payment = paymentmodel(
                      paymentid: '',
                      user: UserId,
                      cardnumber: cardnumbercontriller.text,
                      cvv: cvvcontriller.text,
                      vailduntil: vailduntilcontriller.text);
                  controller.addpayment(payment);
                }
              },
              child: Text('Save', style: TextStyle(fontSize: textmiddlefont)),
            )
        ],
      ),
      body: BlocBuilder<paymentcontroller, paymentstates>(
        builder: (context, state) {
          if (state is getpaymentloadingstate) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (controller.payment.isEmpty) {
            return Center(
              child: isshow == false
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('You don\'t have payment added\n',
                            style: TextStyle(fontSize: textmiddlefont)),
                        TextButton(
                          onPressed: () => showModalBottomSheet(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            context: context,
                            builder: (context) => Container(
                              height: Payment_screenlogo(screensize.height),
                              child: Column(
                                children: [
                                  Divider(
                                    thickness: 3,
                                    endIndent: 150,
                                    indent: 150,
                                  ),
                                  Text('Add payment method',
                                      style:
                                          TextStyle(fontSize: textmiddlefont)),
                                  paymentbutton(() {
                                    Navigator.pop(context);
                                    setState(() {
                                      isshow = true;
                                    });
                                  }, 'Credit or debit card',
                                      Icon(Icons.payment, size: iconsize + 15)),
                                  paymentbutton(
                                      () {},
                                      'PayPal',
                                      paymentlogo(
                                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSX3tpe82SSopy_cb_Rx2zcnG0AmA9TQbrQZw&usqp=CAU')),
                                  paymentbutton(
                                      () {},
                                      'Shop Pay',
                                      paymentlogo(
                                          'https://cdn.shopify.com/s/files/1/0059/2435/6185/files/sp_pay_480x480.png?v=1623658014'))
                                ],
                              ),
                            ),
                          ),
                          child: Text(
                            'Add payment',
                            style: TextStyle(
                                color: Colors.white, fontSize: textmiddlefont),
                          ),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.blueGrey,
                            fixedSize: Size(200, 50),
                            elevation: 4.0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        )
                      ],
                    )
                  : Align(
                      alignment: Alignment.topCenter,
                      child: Form(
                        key: _formstate,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 50, 20, 0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Custom_filed(fieldmodel(
                                  labelText: 'Card Number',
                                  texttype: TextInputType.number,
                                  actiontype: TextInputAction.next,
                                  controller: cardnumbercontriller,
                                  key: cardnumberkey,
                                  onSubmit: (x) {},
                                  lenght: 16)),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  TextButton(
                                    style: TextButton.styleFrom(
                                        fixedSize:
                                            Size(screensize.width / 1.98, 125)),
                                    onPressed: () async {
                                      DateTime? date = await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime(
                                              DateTime.now().year + 5));
                                      if (date != null) {
                                        vailduntilcontriller.text =
                                            date.toString().substring(0, 10);
                                      }
                                    },
                                    child: Custom_filed(
                                      fieldmodel(
                                        hinttext: 'MM/YY',
                                        texttype: TextInputType.text,
                                        actiontype: TextInputAction.next,
                                        controller: vailduntilcontriller,
                                        key: vailduntilkey,
                                        enabled: false,
                                        onSubmit: (x) {},
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: screensize.width / 2.8,
                                    margin: EdgeInsets.only(top: 20),
                                    child: Custom_filed(fieldmodel(
                                        hinttext: '* * *',
                                        texttype: TextInputType.number,
                                        actiontype: TextInputAction.next,
                                        fieldtype: Fieldtype.password,
                                        issecure: true,
                                        controller: cvvcontriller,
                                        key: cvvkey,
                                        onSubmit: (x) {},
                                        lenght: 3)),
                                  )
                                ],
                              ),
                              ListTile(
                                title: Text(
                                  'Your payment method is securely saved for the next time you useMeta Pay. Pavment terms apply.',
                                  style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: textmiddlefont),
                                ),
                                subtitle: Text(
                                  '\nBilling address',
                                  style: TextStyle(
                                      fontSize: textlargefont,
                                      fontWeight: FontWeight.bold),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
            );
          } else if (state is getpaymentErrorstate &&
              controller.payment.isNotEmpty) {
            return Center(
                child: Text('Some thing went wrong',
                    style: TextStyle(fontSize: textmiddlefont)));
          } else {
            return ListView(
              physics: ClampingScrollPhysics(),
              children: [
                Column(
                  children: [
                    for (int i = 0; i < controller.payment.length; i++)
                      Container(
                        height: screensize.height / 4.2,
                        width: screensize.height / 2.7,
                        margin: EdgeInsets.fromLTRB(20, 30, 20, 5),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                                image: AssetImage('assets/credit.png'),
                                fit: BoxFit.fill)),
                        child: Stack(
                          children: [
                            Positioned(
                              top: screensize.height / 6.5,
                              left: screensize.height / 21,
                              child: Text(
                                  '  ****  ****  ****  ${controller.payment[i].cardnumber.substring(12)}',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: textlargefont - 2)),
                            ),
                            Positioned(
                              top: screensize.height / 5.58,
                              left: screensize.height / 4.6,
                              child: Text(
                                  '${controller.payment[i].vailduntil.substring(2, 7)}',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: textmiddlefont)),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                for (int i = 0; i < controller.payment.length; i++)
                  if (DateTime.now().isAfter(
                      DateTime.parse(controller.payment[i].vailduntil)))
                    Align(
                      alignment: Alignment.center,
                      child: Text('The credit card is expired\n',
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: textlargefont,
                              fontWeight: FontWeight.bold)),
                    )
                  else if (DateTime.now().add(Duration(days: 30)).isAfter(
                      DateTime.parse(controller.payment[i].vailduntil)))
                    Align(
                      alignment: Alignment.center,
                      child: Text('The credit card will expire soon\n',
                          style: TextStyle(
                              color: Colors.green.shade700,
                              fontSize: textlargefont,
                              fontWeight: FontWeight.bold)),
                    )
                  else
                    SizedBox(height: 15),
                ListTile(
                  title: Text('   Payment information',
                      style: TextStyle(fontSize: textlargefont)),
                  subtitle: Text('       User information\n',
                      style: TextStyle(fontSize: textsmallfont)),
                ),
                for (int i = 0; i < controller.payment.length; i++)
                  title('Card Number',
                      '  ****  ****  ****  ${controller.payment[i].cardnumber.substring(12)}'),
                for (int i = 0; i < controller.payment.length; i++)
                  title('Vaild Until',
                      '${controller.payment[i].vailduntil.substring(2, 7)}'),
                ListTile(
                  title: Padding(
                    padding: const EdgeInsets.only(bottom: 10, left: 20),
                    child: Row(
                      children: [
                        Icon(Icons.help_outlined, size: textlargefont),
                        Text(' Instructions :',
                            style: TextStyle(fontSize: textlargefont)),
                      ],
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(left: 25, right: 25),
                    child: Text(
                        'You should not share some important information related to the smart card (Credit Card), such as the three numbers on the back of the card (CVV).',
                        style: TextStyle(fontSize: textsmallfont)),
                  ),
                )
              ],
            );
          }
        },
      ),
    );
  }

  paymentbutton(void Function()? onPressed, String data, Widget child) {
    return ListTile(
      onTap: onPressed,
      leading: child,
      title: Text(
        data,
        style:
            TextStyle(fontSize: middletext(MediaQuery.of(context).size.height)),
      ),
    );
  }

  paymentlogo(String url) {
    return Container(
      height: iconSize(MediaQuery.of(context).size.height) + 5,
      width: iconSize(MediaQuery.of(context).size.height) + 15,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.grey),
          image: DecorationImage(image: NetworkImage(url), fit: BoxFit.fill)),
    );
  }

  title(String title, String subtitle) {
    Size scrensize = MediaQuery.of(context).size;
    return ListTile(
      title: Text('        ${title} :',
          style: TextStyle(fontSize: middletext(scrensize.height))),
      subtitle: Padding(
        padding: EdgeInsets.only(left: scrensize.width / 25),
        child: Align(
          alignment: Alignment.center,
          child: Text('${subtitle}',
              style: TextStyle(fontSize: middletext(scrensize.height))),
        ),
      ),
    );
  }
}
