import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black54,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text("Game", style: TextStyle(color: Colors.white),),
          leading: Icon(Icons.menu, color: Colors.white,),
          automaticallyImplyLeading: false,
          actions: [
            Icon(Icons.search, color: Colors.white,)
          ],
        ),
        body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text("Latest Games", style: TextStyle(color: Colors.white, fontSize: 20),),
                  Stack(
                    children: [
                      Positioned(
                          child: Image.asset("assets/img.png"),
                      ),
                      Positioned(
                        bottom: 30,
                          left: 10,
                          child: SizedBox(

                            width: 250,
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(style: TextStyle(color: Colors.white, fontSize: 12),
                                    overflow: .clip,
                                    "Take on the role of Travis Baker – a man with his sights set on becoming the new King of Rockay City, one crime at a time"),
                                SizedBox(height: 4,),
                                Text.rich(
                                  style: TextStyle(fontSize: 12),
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Starting at ",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      TextSpan(
                                        text: "\$23.99",
                                        style: TextStyle(
                                          color: Colors.grey,
                                          decoration: TextDecoration.lineThrough,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "  \$21",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 4,),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 90,
                                      height: 30,
                                      child: ElevatedButton(
                                        onPressed: () {},
                                        child: Text("Buy now", style: TextStyle(color: Colors.white, fontSize: 10),),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.lightGreenAccent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: .circular(5), // 🔥 rectangle
                                          ),

                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 150,
                                      height: 30,
                                      child: ElevatedButton(
                                        onPressed: () {},
                                        child: Row(
                                          children: [
                                            Icon(Icons.add_circle_outline),
                                            Text("Add to whishlist", style: TextStyle(color: Colors.white, fontSize: 10),),
                                          ],
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: .circular(5), // 🔥 rectangle
                                          ),
                                        ),
                                      ),
                                    ),

                                  ],
                                )
                              ],
                            ),
                          )
                      )
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                    Text("Games on Sale", style: TextStyle(color: Colors.white, fontSize: 20),),
                    Icon(CupertinoIcons.right_chevron, color: Colors.white,)
                  ],),
                  SizedBox(height: 10,),
                  SizedBox(
                    height: 300,
                    child:  ListView.builder(
                      scrollDirection: .horizontal,
                      itemCount: 4,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          padding: .all(8),
                          width: 150,
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Image.asset("assets/img1.png"),
                              Text("Base game",style: TextStyle(color: Colors.grey),),
                              Text("Game name", style: TextStyle(color: Colors.white),),
                              Text("50.99", style: TextStyle(color: Colors.white),)

                            ],
                          ),
                        );

                      },

                    )
                    ,
                  ),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text("Most popular games", style: TextStyle(color: Colors.white, fontSize: 20),),
                      Icon(CupertinoIcons.right_chevron, color: Colors.white,)
                    ],),
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 4,
                    itemBuilder: (BuildContext context, int index) {
                      return SizedBox(
                        height: 200,
                        child: Row(
                          children: [
                            Image.asset("assets/img1.png"),
                            SizedBox(width: 20,),
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                SizedBox(height: 20,),
                                Text("Red Dead Redemption 2", style: TextStyle(color: Colors.white, fontSize: 15)),
                                SizedBox(height: 40,),
                                Text("\$30", style: TextStyle(color: Colors.white, fontSize: 15)),
                                SizedBox(height: 40,),
                                SizedBox(
                                  width: 90,
                                  height: 30,
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    child: Text("Buy now", style: TextStyle(color: Colors.white, fontSize: 10),),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.lightGreenAccent,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: .circular(5), // 🔥 rectangle
                                      ),

                                    ),
                                  ),
                                ),

                              ],
                            ),
                            SizedBox(width: 60,),
                            Column(
                              crossAxisAlignment: .start,
                              mainAxisAlignment: .center,
                              children: [
                                Icon(CupertinoIcons.heart, color: Colors.white,),
                                SizedBox(height: 30,),
                                Icon(Icons.add_shopping_cart, color: Colors.white)
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text("Accessories", style: TextStyle(color: Colors.white, fontSize: 20),),
                      Icon(CupertinoIcons.right_chevron, color: Colors.white,)
                    ],),
                  SizedBox(height: 10,),
                  GridWidget()

                ],
              ),
            )
        )
      )
    );
  }
}

class GridWidget extends StatelessWidget {
  const GridWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 8,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.6,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return Container(
          padding: .all(8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.green),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  Positioned(
                    child: SizedBox(
                      height: 200,
                      width: .maxFinite,
                      child: Image.asset("assets/img2.png"),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    child: Icon(CupertinoIcons.heart, color: Colors.white,),
                  )
                ],
              ),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                          .circular(20),

                  ),


                ),
                child: Column(

                  children: [
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        const Text(
                          "Xbox Wireless \nController",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        Text("\$50", style: TextStyle(color: Colors.green, fontSize: 20),)
                      ],
                    ),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        SizedBox(
                          height: 28,
                          child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: EdgeInsets.zero,
                          ),
                          child: const Text(
                            "Buy",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                            ),
                          ),),
                        IconButton(onPressed: (){}, icon: Icon(CupertinoIcons.cart_badge_plus, color: Colors.white,))
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

