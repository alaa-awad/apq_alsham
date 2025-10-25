import 'package:apq_alsham/core/constant_app.dart';
import 'package:apq_alsham/view/home_page/widgets/conect_us.dart';
import 'package:apq_alsham/view/home_page/widgets/custom_app_Image.dart';
import 'package:apq_alsham/view/home_page/widgets/custom_app_bar.dart';
import 'package:apq_alsham/view/home_page/widgets/service_widget.dart';
import 'package:flutter/material.dart';

final ScrollController scrollController = ScrollController();
var containerKey = UniqueKey();

class HomePage extends StatelessWidget {
   const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const CustomAppBar(),
              SizedBox(
                  width: ConstantApp.getWidth(context),
                  height:ConstantApp.isWebMobile?ConstantApp.getHeight(context)*0.35: ConstantApp.getHeight(context)*0.55,
                  child: const CustomAppImage()),
              const ServiceWidget(),
              const ConnectUs(),
              Container(
                key: containerKey,
              ),

            ],
          ),
        ),
      ),
    );
  }
}
