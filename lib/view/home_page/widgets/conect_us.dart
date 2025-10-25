import 'package:apq_alsham/core/constant_app.dart';
import 'package:apq_alsham/view/home_page/widgets/contact_item.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:js' as js;


String emailAccount = "rosalena.uae@gmail.com";

class ConnectUs extends StatelessWidget {
  const ConnectUs({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Container(
      color: HexColor("#CF6359"),
      width: MediaQuery.of(context).size.width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
                onTap: telephone,
                child: contactItem(
                  icon: FontAwesomeIcons.phone,
                  text: "0505161988",
                )),
            InkWell(
              onTap: whatsCall,
              child: contactItem(
                  icon: FontAwesomeIcons.whatsapp, text: "0505161988"),
            ),
            InkWell(
              onTap: whatsCall,
              child: contactItem(
                  icon: FontAwesomeIcons.locationDot, text: "United Arab Emirates"),
            ),
            // InkWell(
            //     onTap: email,
            //     child:
            //     contactItem(icon: Icons.email, text: emailAccount)),

          ],),
      ),
    );
  }
}

void whatsCall() {
  launchUrl(Uri.parse('https://wa.me/${00971}0505161988?text=Hi'),
      mode: LaunchMode.externalApplication);
}

void location() async {
  await MapLauncher.showMarker(
    mapType: MapType.google,
    coords: Coords(24.466667, 54.36666),
    title: "Abo Dubai",
    description: "Location Abo Dubai",
  );
}

void email() {
  launch("mailto:$emailAccount?subject");
}

void telephone() async{
  // Call the JavaScript function for conversion tracking
  js.context.callMethod('gtag_report_conversion', [null]);
  // Launch the telephone call
  await launch("tel://0505161988");
}

