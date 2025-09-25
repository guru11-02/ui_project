import 'package:flutter/material.dart';
import 'package:untitled1/Dashboard/Dashboard_page.dart';
import 'package:untitled1/Dashboard/dashboard_home.dart';


class pagenoti extends StatefulWidget {
  const pagenoti({super.key});

  @override
  State<pagenoti> createState() => _pagenotiState();
}

class _pagenotiState extends State<pagenoti> {


  void alertdialog ()async{
    showDialog(context: context, builder:(context) {
      return AlertDialog(
          backgroundColor: Colors.white,
          title: SizedBox(
              height: 200,
              child: Image.network("https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcRwcjBzKVSeZPh7peMWNb8LRpWAT6CLpuKLf9vE0Pi6p3UPfSlJ")),
          content:Container(
            decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(5)
            ),

            child: InkWell(
              onTap: (){
                Navigator.of(context).pop();
              },
              child: ListTile(
                title:Text("Congrats! New Lead Received!",style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                ),),
                subtitle:Text("Now Let's Start",style: TextStyle(
                    fontSize: 20,
                    color: Colors.white
                ),),
                trailing: Icon(Icons.arrow_right_alt,color:
                Colors.white,size: 30,
                ),
              ),
            ),
          )

      );
    } );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.cancel,size: 20,),
        title: Text("Notificastioons",style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
        ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              alignment: AlignmentGeometry.topRight,
              children: [
                Icon(Icons.notifications,color: Colors.green,),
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
          )
        ],
      ),
      body: ListView( // Outer ListView
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: ListTile(
                    title: Text("New Lead",style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold
                    ),),

                    subtitle:Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.black12
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("jestinn Varshase",style: TextStyle(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.bold
                            ),),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.green
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("New Lead",style: TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.bold
                            ),),
                          ),
                        ),
                      ],
                    ), trailing: InkWell(
                    onTap: (){
                      setState(() {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard()));
                        alertdialog();
                      });
                    },
                    child: Icon(Icons.arrow_circle_right_outlined,size: 20,color: Colors.grey,),
                  ),

                ),
              ),
            ),

            SizedBox(
              height: 5,
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: ListTile(
                  title: Text("New Lead",style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.bold
                  ),),

                  subtitle:Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.black12
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("jestinn Varshase",style: TextStyle(
                              fontSize: 10,
                              color: Colors.black,
                              fontWeight: FontWeight.bold
                          ),),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.green
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("New Lead",style: TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.bold
                          ),),
                        ),
                      ),
                    ],
                  ), trailing: InkWell(
                  onTap: (){
                    setState(() {

                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard()));
                      alertdialog();
                    });
                  },
                  child: Icon(Icons.arrow_circle_right_outlined,size: 20,color: Colors.grey,),
                ),

                ),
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
                  return   Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      child: ListTile(
                        title: Text("New Lead",style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold
                        ),),

                        subtitle:Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.black12
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("jestinn Varshase",style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold
                                ),),
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),

                          ],
                        ), trailing: InkWell(
                        onTap: (){
                          setState(() {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard()));
                            alertdialog();
                          });
                        },
                        child: Icon(Icons.arrow_circle_right_outlined,size: 20,color: Colors.grey,),
                      ),

                      ),
                    ),
                  );
                },
              ),
            ),
            // ),
          ]),

    );
  }
}