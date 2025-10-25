import 'package:apq_alsham/core/constant_app.dart';
import 'package:flutter/material.dart';

class contactItem extends StatelessWidget {
  IconData icon;
  String text;
  contactItem({required this.icon, required this.text, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    //  double padding = MediaQuery.of(context).size.width*0.13;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: ConstantApp.isWebMobile?20: 30,
            color: Colors.white,
          ),
          const SizedBox(
            height: 20,
          ),
          SelectableText(
            text,
            maxLines: 2,
            style: ConstantApp.textStyle(context: context,color: Colors.white,fontWeight: FontWeight.bold,size: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
