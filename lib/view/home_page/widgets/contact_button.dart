import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../core/constant_app.dart';
import 'conect_us.dart';

class ContactButton extends StatelessWidget {
  const ContactButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: ConstantApp.isWebMobile?Row(children: [
        MaterialButton(
          onPressed: telephone,
          color: const Color(0xFFCF6359),
          textColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child:  const Icon(FontAwesomeIcons.phone,color: Colors.white,size: 15,),
        ),
        const SizedBox(width: 5,),
        MaterialButton(
          onPressed: whatsCall,
          textColor: Colors.white,
          color: const Color(0xFFCF6359),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child: const Icon(FontAwesomeIcons.whatsapp,color: Colors.white,size: 15,),
        ),
      ],):
      Row(children: [
        MaterialButton(
          onPressed: telephone,
          color: const Color(0xFFCF6359),
          textColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child:  Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Icon(FontAwesomeIcons.phone,color: Colors.white,size: 20,),
                const SizedBox(width: 10,),
                Text("Call Us".tr),
              ],
            ),
          ),
        ),
        const SizedBox(width: 20,),
        MaterialButton(
          onPressed: whatsCall,
          textColor: Colors.white,
          color: const Color(0xFFCF6359),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child:   Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Icon(FontAwesomeIcons.whatsapp,color: Colors.white,size: 25,),
                const SizedBox(width: 5,),
                Text("Chat WhatsApp".tr),
              ],
            ),
          ),
        ),
      ],),
    );
  }
}
