import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:travel/model/travelModel.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var selectedIndex = 0;
  double imageSize = 55;
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // backgrand image
              Container(
                color: const Color.fromARGB(255, 255, 255, 255),
                width: double.infinity,
                height: size.height / 1.75,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: size.height / 2.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(60),
                          bottomRight: Radius.circular(60),
                        ),
                        image: DecorationImage(
                          image: AssetImage(travelList[selectedIndex].image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                
                    // head icons
                    Positioned(
                      right: 0,
                      top: 0,
                      left: 0,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color.fromARGB(100, 255, 255, 255),
                              ),
                              child: const Icon(CupertinoIcons.arrow_left),
                            ),
                            // Container(
                            //   width: 50,
                            //   height: 50,
                            //   decoration: const BoxDecoration(
                            //     shape: BoxShape.circle,
                            //     color: const Color.fromARGB(100, 255, 255, 255),
                            //   ),
                            //   child: const Icon(CupertinoIcons.heart),
                            // ),
                          ],
                        ),
                      ),
                    ),
                    // images list
                    Positioned(
                      right: size.width/100,
                      top: size.height/20,
                      child: SizedBox(
                        width: size.width/3,
                        height: size.height/0.1,
                        child: ListView.builder(
                          itemCount: travelList.length,
                          itemBuilder: (context, index) {
                            return imageitem(index);
                          },
                        ),
                      ),
                    ),
                    // name & place
                    Positioned(
                      left: size.width / 15,
                      bottom: size.height/10,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            travelList[selectedIndex].name,
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Arkitech',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              backgroundColor: Color.fromARGB(140, 96, 80, 80),
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                CupertinoIcons.placemark_fill,
                                color: Colors.white,
                              ),
                              SizedBox(width: 5),
                              Text(
                                travelList[selectedIndex].location,
                                style: TextStyle(
                                  fontFamily: 'Arkitech',
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.white,
                                  backgroundColor: const Color.fromARGB(
                                    140,
                                    96,
                                    80,
                                    80,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // SizedBox(
              //   height: size.height/60,
              // )
              
              Container(
                height: size.height/1,
                width: double.infinity,
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Card(
                          elevation: 3,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(20),
                            side: BorderSide(
                              color: Color.fromARGB(40, 0, 0, 0),
                              width: 1,
                            ),
                          ),
                          child: Container(
                            width: size.width/5,
                            height: size.height/9,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  "Distance",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  travelList[selectedIndex].distance + " Km ",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const Color.fromARGB(
                                      255,
                                      81,
                                      173,
                                      249,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Card(
                          elevation: 3,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(20),
                            side: BorderSide(
                              color: Color.fromARGB(40, 0, 0, 0),
                              width: 1,
                            ),
                          ),
                          child: Container(
                            width: size.width/5,
                            height: size.height/9,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  "Temp",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  travelList[selectedIndex].temp + "\u00B0 C ",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const Color.fromARGB(
                                      255,
                                      81,
                                      173,
                                      249,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Card(
                          elevation: 3,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(20),
                            side: BorderSide(
                              color: Color.fromARGB(40, 0, 0, 0),
                              width: 1,
                            ),
                          ),
                          child: Container(
                            width: size.width/5,
                            height: size.height/9,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text(
                                  "Rating",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  travelList[selectedIndex].rating,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const Color.fromARGB(
                                      255,
                                      81,
                                      173,
                                      249,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
              
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Description",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 7),
                          ExpandableText(
                            travelList[selectedIndex].discription,
                            expandText: "Read more",
                            collapseText: "Less",
                            textDirection: TextDirection.ltr,
                            linkColor: Colors.blue,
                          ),
                          SizedBox(height: 25),
                          Row(
                            
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Total Price"),
                                  Text(
                                    travelList[selectedIndex].price,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 30,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                width: size.width/5,
                                height: size.height/12,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color.fromARGB(
                                    255,
                                    81,
                                    173,
                                    249,
                                  ),
                                ),
                                child: Icon(CupertinoIcons.arrow_right),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget imageitem(int index) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: AnimatedContainer(
              decoration: BoxDecoration(
                border: Border.all(width: 3, color: Colors.white),
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(travelList[index].image),
                ),
              ),
              duration: const Duration(milliseconds: 500),

              width: selectedIndex == index ? 65 + 15 : 65,
              height: selectedIndex == index ? 65 + 15 : 65,
            ),
          ),
        ),
      ],
    );
  }
}