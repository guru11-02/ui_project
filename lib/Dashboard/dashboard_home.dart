import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:untitled1/leads/notification_page.dart';
class homedash extends StatefulWidget {
  const homedash({super.key});

  @override
  State<homedash> createState() => _homedashState();
}

class _homedashState extends State<homedash> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Hi prijith",style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),),
        actions: [
          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> pagenoti() ));
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Stack(
                alignment: AlignmentGeometry.topRight,
                children: [
                  Icon(Icons.notifications),
                  Container(
                    height: 12,
                    width: 12,
                    decoration:BoxDecoration(
                        color: Colors.red
                    ),
                    child: Center(child: Text("2",style: TextStyle(
                        fontSize: 8,
                        color: Colors.white
                    ),)),
                  )
                ],
              ),
            ),
          )
        ],

      ),
      body: Expanded(
        child: ListView(
          children: [
            Row(
              children: [
                Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(

                        decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(5)
                        ),

                        child: Flexible(
                          child: ListTile(
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Column(
                                  children: [
                                    Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(100),
                                            color: Colors.white
                                        ),
                                        child: Icon(Icons.auto_graph_outlined,color: Colors.green,size: 30,)),
                                  ],
                                ),
                                Text("Sales Closed today",style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white
                                ),),
                                Text("14",style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white
                                ),),


                              ],
                            ),

                          ),
                        ),
                      ),
                    )
                ),
                Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Container(

                            decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(5)
                            ),

                            child: ListTile(
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(100),
                                          color: Colors.white
                                      ),
                                      child: Icon(Icons.auto_graph_outlined,color: Colors.orange,size: 30,)),
                                  Text("Cold Leads",style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.white
                                  ),),
                                  Text("2",style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white
                                  ),),

                                ],
                              ),

                            ),
                          ),
                        ],
                      ),
                    )
                ),
              ],
            ),

            Row(
              children: [
                Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(

                        decoration: BoxDecoration(

                            borderRadius: BorderRadius.circular(5)
                        ),

                        child: Flexible(
                          child: ListTile(
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [


                                ListTile(
                                  leading: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                       color: Colors.purple
                                      ),
                                       child: Icon(Icons.link,color: Colors.white,size: 30,)),
                                  title: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,

                                    children: [
                                      Text("Payment Links",style: TextStyle(
                                        fontSize: 18
                                      ),),
                                      Text("14",style: TextStyle(
                                          fontSize: 18,
                                        fontWeight: FontWeight.bold
                                      ),),
                                    ],
                                  ),
                                ),
                                ListTile(
                                  leading: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(100),
                                          color: Colors.green
                                      ),
                                      child: Icon(Icons.star_border,color: Colors.white,size: 30,)),
                                  title: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Excelled sale",style: TextStyle(
                                          fontSize: 18
                                      ),),
                                      Text("₹1,10,000",style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold
                                      ),),
                                    ],
                                  ),
                                ),
                                ListTile(
                                  leading: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(100),
                                          color: Colors.orange
                                      ),
                                      child: Icon(Icons.add_circle_outline,size: 30,color: Colors.white,)),
                                  title: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Pending target",style: TextStyle(
                                          fontSize: 18
                                      ),),
                                      Text("₹1,10,000",style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold
                                      ),),
                                    ],
                                  ),
                                ),



                              ],
                            ),

                          ),
                        ),
                      ),
                    )
                ),
                Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(

                        decoration: BoxDecoration(

                            borderRadius: BorderRadius.circular(5)
                        ),

                        child: Flexible(
                          child: ListTile(
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [


                                ListTile(
                                  leading: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(100),
                                          color: Colors.redAccent
                                      ),
                                      child: Icon(Icons.payment,color: Colors.white,size: 30,)),
                                  title: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Partial Payment",style: TextStyle(
                                          fontSize: 18
                                      ),),
                                      Text("4",style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold
                                      ),),
                                    ],
                                  ),
                                ),
                                ListTile(
                                  leading: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(100),
                                          color: Colors.blue
                                      ),
                                      child: Icon(Icons.arrow_forward_outlined,color: Colors.white,size: 30,)),
                                  title: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Actual sale",style: TextStyle(
                                          fontSize: 18
                                      ),),
                                      Text("₹80,000",style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold
                                      ),),
                                    ],
                                  ),
                                ),
                                ListTile(
                                  leading: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(100),
                                          color: Colors.yellow
                                      ),
                                      child: Icon(Icons.percent,color: Colors.white,size: 30,)),
                                  title: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Performance",style: TextStyle(
                                          fontSize: 18
                                      ),),
                                      Text("90%",style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold
                                      ),),
                                    ],
                                  ),
                                ),



                              ],
                            ),

                          ),
                        ),
                      ),
                    )
                ),
              ],
            ),



            Card(
              child: ListTile(
                title: Text("Performance",style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),),
                subtitle: Image.network("data:image/jpeg;base64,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",
                fit: BoxFit.fill,
                )
              ),
            ),
            Card(
              child: ListTile(
                title: Text("This month",style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                ),),
                  subtitle: Image.network("data:image/jpeg;base64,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",
                    fit: BoxFit.fill,
                  )
              ),
            )

          ],
        ),
      ),
    );
  }
}