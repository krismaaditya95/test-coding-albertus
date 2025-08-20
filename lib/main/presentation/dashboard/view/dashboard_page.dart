

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_coding_albertus/config/themes/app_themes.dart';
import 'package:test_coding_albertus/core/constants/assets.dart';
import 'package:test_coding_albertus/core/shared_widgets/albertus_button.dart';
import 'package:test_coding_albertus/main/presentation/dashboard/getx/dashboard_controller.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Gallery',
          style: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold
          ),
        ),

        leading: IconButton(
            onPressed: (){

            }, icon: Icon(CupertinoIcons.bars)
        ),

        actions: [
          Container(
            margin: EdgeInsets.only(right: 14),
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppThemes.cBlue
            ),
            child: Text(
              'A',
              style: TextStyle(
                  fontSize: 12.0,
                  fontWeight: FontWeight.bold,
                color: AppThemes.whiteFFFCFB
              ),
            ),
          )
        ],

        elevation: 1.0,
        shadowColor: AppThemes.lightGrey,
        toolbarHeight: 60,
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){},
        child: Text(
          '+',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold
          ),
        ),
      ),

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for(var item in controller.filters)
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        color: AppThemes.cBlue
                      ),

                      child: Text(
                        item.toString(),
                        style: TextStyle(
                          fontSize: 12,
                          color: AppThemes.whiteFFFCFB
                        ),
                      ),
                    )
                ],
              ),
            ),

            Container(
              // margin: EdgeInsets.only(bottom: 200),
              height: MediaQuery.of(context).size.height * 0.65,
              color: AppThemes.lightGrey,
              child: GridView.count(
                primary: false,
                  padding: EdgeInsets.all(14),
                  crossAxisSpacing: 10,
                  crossAxisCount: 2,
                children: [
                  Image.asset(
                    image01
                  ),
                  Image.asset(
                      image02
                  ),
                  Image.asset(
                      image03
                  ),
                  Image.asset(
                      image04
                  ),
                  Image.asset(
                      image01
                  ),
                  Image.asset(
                      image02
                  ),
                  Image.asset(
                      image03
                  ),
                  Image.asset(
                      image04
                  ),
                  Image.asset(
                      image01
                  ),
                  Image.asset(
                      image02
                  ),
                  Image.asset(
                      image03
                  ),
                  Image.asset(
                      image04
                  ),
                ],
              ),
            ),

            Container(
              margin: EdgeInsets.only(left: 14, bottom: 100, right: 14),
              width: double.infinity,
              child: AlbertusButton(
                  onPressed: (){

                  },
                buttonText: 'Load More',
              ),
            )

          ],
        ),
      ),
    );
  }
}
