import 'package:flutter/material.dart';
import 'package:getwidget/getwidget.dart';
import 'package:untitled/details/view/details_view.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SCM"),),
      body: Column(
        children: [
          /// 🔹 TOP SECTION
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xffB6B8D0)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: Color(0xff0096FC),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                          ),
                        ),
                        child: Text("Summary", style: TextStyle(color: Colors.white)),
                      ),
                      Text("SLD"),
                      Padding(
                        padding: EdgeInsets.only(right: 32),
                        child: Text("Data"),
                      )
                    ],
                  ),

                  Divider(),
                  Text("Electricity"),
                  Divider(),

                  Container(
                    padding: EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff398FC9), width: 16),
                      borderRadius: BorderRadius.circular(256),
                    ),
                    child: Column(
                      children: [
                        Text("Total Power"),
                        Text("5.53KW"),
                      ],
                    ),
                  ),

                  GFProgressBar(
                    lineHeight: 30,
                    percentage: 0.5,
                    backgroundColor: Color(0xff6C99B833),
                    progressBarColor: Color(0xff264DF0),
                  ),

                  /// ✅ NOW Expanded works
                  Expanded(
                    child: ListView.builder(
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.all(12),
                          margin: EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            border: Border.all(color: Color(0xffA5A7B9)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.apartment),
                                  SizedBox(width: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            height: 8,
                                            width: 8,
                                            decoration: BoxDecoration(
                                              color: Color(0xff78C6FF),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          SizedBox(width: 6),
                                          Text("Data View (Active)"),
                                        ],
                                      ),
                                      Text("Data1 : 356678"),
                                      Text("Data2 : 356678"),
                                    ],
                                  ),
                                ],
                              ),
                              GestureDetector(
                                onTap:(){
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetailsView(),
                                    ),
                                  );

                        },
                                  child: Icon(Icons.arrow_forward_ios)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 32,),

          /// 🔹 GRID SECTION
          Expanded(
            flex: 1,
            child: GridView.builder(
              itemCount: 8,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                return Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Color(0xffB6B8D0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    Icon(Icons.pages),
                    Text("Analysis Pro")
                  ],)
                );
              },
            ),
          ),
        ],
      ),

    );
  }
}
