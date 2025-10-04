import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';

String countrycode = '+20';

class Country_widget extends StatefulWidget {
  const Country_widget({super.key});

  @override
  State<Country_widget> createState() => _Country_widgetState();
}

class _Country_widgetState extends State<Country_widget> {
  @override
  Widget build(BuildContext context) {
    return CountryCodePicker(
      onChanged: (value) {
        countrycode = value.code!;
        setState(() {});
      },
      // Initial selection and favorite can be one of code ('IT') OR dial_code('+39')
      initialSelection: 'Eg',
      favorite: ['+20', 'EG'],
      // optional. Shows only country name and flag
      showCountryOnly: false,
      // optional. Shows only country name and flag when popup is closed.
      showOnlyCountryWhenClosed: false,
      // optional. aligns the flag and the Text left
      alignLeft: false,
    );
  }
}
