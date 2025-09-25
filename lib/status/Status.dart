import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class Staus_page extends StatefulWidget {
  const Staus_page({super.key});

  @override
  State<Staus_page> createState() => _Staus_pageState();
}

class _Staus_pageState extends State<Staus_page> {

  bool ishoow = false;



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body:SafeArea(
        child: ListView( // Outer ListView
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Visibility(
                  visible: ishoow,
                  child:Card(
                      color: Colors.grey[350],
                      child:
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.black12
                        ),
                        child: Card(
                          child: ListTile(
                            title: TextFormField(
                              decoration: InputDecoration(
                                label: Text("Search",style: TextStyle(

                                ),),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide.none
                                ),
                              ),
                            ),

                          ),
                        ),
                      )
                  )

              ),
            ),


            Card(
              child: ListTile(
                  title:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                      children: [ Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text("jestin varshase",style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontWeight: FontWeight.bold
                          ),),
                          InkWell(
                              onTap: (){
                                  },
                              child: Icon(Icons.arrow_circle_right,color: Colors.grey,))


                        ],
                      ),
                        Text("Product name",style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey
                        ),),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Container(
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
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.orange
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("Partially Paid",style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ]
                  ),

                  subtitle:Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Center(

                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FaIcon(FontAwesomeIcons.whatsapp,color: Colors.white,)
                              )
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),


                      Expanded(
                        child: Container(

                          decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(5)
                          ),

                          child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.call,color: Colors.white,),
                              )
                          ),
                        ),
                      ),

                      const SizedBox(
                        width: 10,
                      ),


                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.blueAccent,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.message,color: Colors.white,),
                              )
                          ),
                        ),
                      ),


                    ],
                  )

              ),
            ),
          // Other widgets in the outer ListView
          //Container(
         // height: double.maxFinite, // Give a specific height to the inner ListView's container
          //child:
          SizedBox(
            height: 1100,
            child: ListView.builder( // Inner ListView.builder
              itemCount: 20,
              itemBuilder: (context, index) {
                return   Card(
                  child: ListTile(

                      title:Column(
                        crossAxisAlignment:CrossAxisAlignment.start ,
                          children: [ Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              Text("Markus Coralo",style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold
                              ),),
                              InkWell(
                                  onTap: (){
                                  },
                                  child: Icon(Icons.arrow_circle_right,color: Colors.grey,))


                            ],
                          ),
                                Text("Product name",style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey
                                ),),
                            
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Container(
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
                                ],
                              ),
                            ),
                          ]
                      ),

                      subtitle:Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(5)
                              ),
                              child: Center(

                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: FaIcon(FontAwesomeIcons.whatsapp,color: Colors.white,)
                                  )
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),


                          Expanded(
                            child: Container(

                              decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(5)
                              ),

                              child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Icon(Icons.call,color: Colors.white,),
                                  )
                              ),
                            ),
                          ),

                          const SizedBox(
                            width: 10,
                          ),


                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.blueAccent,
                                  borderRadius: BorderRadius.circular(5)
                              ),
                              child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Icon(Icons.message,color: Colors.white,),
                                  )
                              ),
                            ),
                          ),


                        ],
                      )

                  ),
                );
              },
            ),
          ),
             // ),
        ]),
      )




    );
  }
}
