import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constant_app.dart';

class LanguageDropDown extends StatefulWidget {
  const LanguageDropDown({super.key});

  @override
  LanguageDropDownState createState() => LanguageDropDownState();
}

class LanguageDropDownState extends State<LanguageDropDown> {
  String _selectedLanguage = 'Arabic';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // Background color of the DropdownButton
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: <Widget>[
          const Icon(Icons.language,
              color: Color(0xFFCF6359)), // Icon for language
          DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              isExpanded: true,
              hint: Text(
                'Select Item',
                style: TextStyle(
                  fontSize: 14,
                  color: Theme.of(context).hintColor,
                ),
              ),
              items: ["Arabic", "English"]
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item.tr,
                          style: const TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ))
                  .toList(),
              value: _selectedLanguage,
              onChanged: (String? value) {
                if (value == "Arabic") {
                  var locale = const Locale("ar", "Ar");
                  ConstantApp.sharedPreferences!.setString("lang", "ar");
                  ConstantApp.sharedPreferences!.setString("country", "Ar");
                  Get.updateLocale(locale);
                } else {
                  var locale = const Locale('en', 'US');
                  Get.updateLocale(locale);
                  ConstantApp.sharedPreferences!.setString("lang", "en");
                  ConstantApp.sharedPreferences!.setString("country", "US");
                }
                setState(() {
                  _selectedLanguage = value ?? "English";
                });
              },
              style: ConstantApp.textStyle(
                context: context,
                color: const Color(0xFFCF6359),
              ),
              buttonStyleData:  ButtonStyleData(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 40,
                width: ConstantApp.isWebMobile ? 100 : 140,
              ),
              menuItemStyleData: const MenuItemStyleData(
                height: 40,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
