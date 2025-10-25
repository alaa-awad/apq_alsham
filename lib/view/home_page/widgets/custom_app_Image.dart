
import 'package:flutter/material.dart';
import '../../../core/constant_app.dart';

class CustomAppImage extends StatelessWidget {
  const CustomAppImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0,left: 10.0),
            child: Container(
                width: MediaQuery.of(context).size.width,
                height: ConstantApp.isWebMobile?MediaQuery.of(context).size.height * 0.4: MediaQuery.of(context).size.height * 0.8,
                decoration:  BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/logo2.png",
                    ),
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),),
          ),
        ],
      ),
    );
  }
}
