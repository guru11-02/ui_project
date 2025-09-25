import 'package:flutter/material.dart';
import 'package:untitled1/status/edit_page.dart';
class Det_page extends StatefulWidget {
  const Det_page({super.key});

  @override
  State<Det_page> createState() => _Det_pageState();
}

class _Det_pageState extends State<Det_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: ListTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text("Markus Coralo",style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold
                                ),),
                                Text("Product name",style: TextStyle(
                                  fontSize: 18,color: Colors.grey
                                ),)
                              ],
                            ),
                            Column(
                              children: [
                                Icon(Icons.arrow_circle_up_sharp,color: Colors.grey,)
                              ],
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Email",style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.grey
                                  ),),
                                  Text("markuso@gmail.com",style: TextStyle(
                                    fontSize: 18,
                                  ),)
                                ],
                              ),
                            ),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Email",style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.grey
                                  ),),
                                  Text("+91 9876543210",style: TextStyle(
                                    fontSize: 18,

                                  ),)
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.black12
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("Create on 18-1021",style: TextStyle(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("",style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.grey
                                  ),),
                                  Text("",style: TextStyle(
                                    fontSize: 18,
                                  ),)
                                ],
                              ),
                            ),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ElevatedButton(
                                      onPressed: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>edit_page()));
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue
                                      ),
                                      child: Text("Complete Admission",style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,color: Colors.white
                                      ),))
                                ],
                              ),
                            )
                          ],
                        ),
                      ),


                    ],
                  ),

                ),

              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: ListTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text("Markus Coralo",style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold
                                ),),
                                Text("Product name",style: TextStyle(
                                    fontSize: 18,color: Colors.grey
                                ),)
                              ],
                            ),
                            Column(
                              children: [
                                Icon(Icons.arrow_circle_up_sharp,color: Colors.grey,)
                              ],
                            )
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.black12
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("Create on 18-1021",style: TextStyle(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("",style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.grey
                                  ),),
                                  Text("",style: TextStyle(
                                    fontSize: 18,
                                  ),)
                                ],
                              ),
                            ),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ElevatedButton(
                                      onPressed: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>edit_page()));
                                      },
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue
                                      ),
                                      child: Text("Complete Admission",style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,color: Colors.white
                                      ),))
                                ],
                              ),
                            )
                          ],
                        ),
                      ),


                    ],
                  ),

                ),

              ),
            ),
          ],

      ),

    );
  }
}
