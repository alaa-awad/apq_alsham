import 'package:apq_alsham/core/colors.dart';
import 'package:apq_alsham/core/constant_app.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'conect_us.dart';
import 'contact_button.dart';
import 'lanaguage_dropDown.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: ConstantApp.getWidth(context),
        height: ConstantApp.getHeight(context) * 0.1,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            LanguageDropDown(),
            ContactButton(),
          ]),
        ),
      ),
    );
  }
}
