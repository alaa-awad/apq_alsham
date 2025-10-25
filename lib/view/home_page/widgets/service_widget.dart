import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../core/constant_app.dart';
import 'conect_us.dart';

class ServiceWidget extends StatelessWidget {
  const ServiceWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        children: [
          ConstantApp.isWebMobile?Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: ConstantApp.getWidth(context) * 0.8,
                height: ConstantApp.isWebMobile
                    ? MediaQuery.of(context).size.height * 0.2
                    : MediaQuery.of(context).size.height * 0.35,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/car vip.jpg",
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              const SizedBox(
                width: 1,
              ),
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.8,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      "vip title".tr,
                      style: ConstantApp.textStyle(context: context),textAlign: TextAlign.center
                    ),
                    SelectableText("vip text".tr,
                        style: ConstantApp.textStyle(context: context),
                        textAlign: TextAlign.center),
                    bookNowWidget(context),
                  ],
                ),
              ),

            ],
          )
          :Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: ConstantApp.getWidth(context) * 0.35,
                height: ConstantApp.isWebMobile
                    ? MediaQuery.of(context).size.height * 0.25
                    : MediaQuery.of(context).size.height * 0.35,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/car vip.jpg",
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              const SizedBox(
                width: 1,
              ),
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.4,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      "vip title".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText("vip text".tr,
                        style: ConstantApp.textStyle(context: context),
                        textAlign: TextAlign.center),
                    bookNowWidget(context),
                  ],
                ),
              )
            ],
          ),
          SizedBox(
            height: ConstantApp.getHeight(context)*0.08,
          ),
          ConstantApp.isWebMobile?
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: ConstantApp.getWidth(context) * 0.8,
                height: ConstantApp.isWebMobile
                    ? MediaQuery.of(context).size.height * 0.2
                    : MediaQuery.of(context).size.height * 0.35,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/driver.jpg",
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              const SizedBox(
                width: 1,
              ),
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.8,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  crossAxisAlignment:  CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      "2 title".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "2 title2".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "2 title3".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "2 title4".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "2 title5".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    bookNowWidget(context),
                  ],
                ),
              ),
            ],
          ):
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.4,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      "2 title".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "2 title2".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "2 title3".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "2 title4".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "2 title5".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    bookNowWidget(context),
                  ],
                ),
              ),
              const SizedBox(
                width: 1,
              ),
              Container(
                width: ConstantApp.getWidth(context) * 0.35,
                height: ConstantApp.isWebMobile
                    ? MediaQuery.of(context).size.height * 0.15
                    : MediaQuery.of(context).size.height * 0.35,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/driver.jpg",
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ],
          ),
          SizedBox(
            height: ConstantApp.getHeight(context)*0.08,
          ),
          ConstantApp.isWebMobile?Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: ConstantApp.getWidth(context) * 0.8,
                height: ConstantApp.isWebMobile
                    ? MediaQuery.of(context).size.height * 0.2
                    : MediaQuery.of(context).size.height * 0.35,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/delevery_food.jpg",
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              const SizedBox(
                width: 1,
              ),
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.8,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      "food title".tr,
                      style: ConstantApp.textStyle(context: context),
                      textAlign: TextAlign.center,
                    ),
                    SelectableText(
                      "food text".tr,
                      textAlign: TextAlign.center,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    bookNowWidget(context),
                  ],
                ),
              )
            ],
          ): Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: ConstantApp.getWidth(context) * 0.35,
                height: ConstantApp.isWebMobile
                    ? MediaQuery.of(context).size.height * 0.15
                    : MediaQuery.of(context).size.height * 0.35,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/delevery_food.jpg",
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              const SizedBox(
                width: 1,
              ),
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.4,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      "food title".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "food text".tr,
                      textAlign: TextAlign.center,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    bookNowWidget(context),
                  ],
                ),
              )
            ],
          ),
          SizedBox(
            height: ConstantApp.getHeight(context)*0.08,
          ),
          ConstantApp.isWebMobile?Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: ConstantApp.getWidth(context) * 0.8,
                height: ConstantApp.isWebMobile
                    ? MediaQuery.of(context).size.height * 0.2
                    : MediaQuery.of(context).size.height * 0.35,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/Pet.jpg",
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              const SizedBox(
                width: 1,
              ),
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.8,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      "animals text".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "animals title".tr,
                      textAlign: TextAlign.center,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    bookNowWidget(context),
                  ],
                ),
              ),


            ],
          ):
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.4,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SelectableText(
                      "animals text".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "animals title".tr,
                      textAlign: TextAlign.center,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    bookNowWidget(context),
                  ],
                ),
              ),
              const SizedBox(
                width: 1,
              ),
              Container(
                width: ConstantApp.getWidth(context) * 0.3,
                height: ConstantApp.isWebMobile
                    ? MediaQuery.of(context).size.height * 0.15
                    : MediaQuery.of(context).size.height * 0.35,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage(
                      "assets/images/peta animals.jpg",
                    ),
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ],
          ),
          SizedBox(
            height: ConstantApp.getHeight(context)*0.03,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.4,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SelectableText(
                      "5 title".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "5 title1".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "5 title2".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "5 title3".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                  ],
                ),
              ),
              SizedBox(width: ConstantApp.getWidth(context)*0.1,),
              SizedBox(
                width: ConstantApp.getWidth(context) * 0.4,
                height: ConstantApp.getHeight(context) * 0.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SelectableText(
                      "5 title4".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "5 title5".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "5 title6".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                    SelectableText(
                      "5 title7".tr,
                      style: ConstantApp.textStyle(context: context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

 Widget bookNowWidget(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10,),
        SizedBox(
          width:ConstantApp.isWebMobile? ConstantApp.getWidth(context)*0.4 : ConstantApp.getWidth(context)*0.2,
          child: MaterialButton(
            onPressed: whatsCall,
            textColor: Colors.white,
            color: const Color(0xFFCF6359),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child:   Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(FontAwesomeIcons.whatsapp,color: Colors.white,size: 25,),
                  const SizedBox(width: 5,),
                  Text("Book now".tr),
                ],
              ),
            ),
          ),
        ),
      ],
    );
 }
}
