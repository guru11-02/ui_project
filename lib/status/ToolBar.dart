import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:untitled1/status/Status.dart';
import 'package:untitled1/status/dettails_page.dart';
import 'package:untitled1/status/last_status.dart';
class Tool_Bar extends StatefulWidget {
  const Tool_Bar({super.key});

  @override
  State<Tool_Bar> createState() => _Tool_BarState();
}

class _Tool_BarState extends State<Tool_Bar> {

  bool ischeck1 = false;
  bool ischeck2 = true;
  bool ischeck3 = false;

  String a = "Follow up";


  void showbottomsheetcontent(int? id)async{
    showModalBottomSheet(
        elevation: 1,
        isScrollControlled: true,
        context: context, builder: (_)=>SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: EdgeInsets.only(
                top: 15,
                left: 15,
                right: 15,
                bottom: MediaQuery.of(context).viewInsets.bottom
            ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Center(
                    child: Text("Filter",style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                    ),),
                  ),
                  const SizedBox(
                    height: 10,
                  ),

                  Container(

                    child: Card(
                      color: Colors.white30,

                      child: ListTile(
                        title: TextFormField(
                          decoration: InputDecoration(
                            label: Text("Name",style: TextStyle(
                                color: Colors.grey

                            ),),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none
                            ),
                          ),
                        ),

                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(

                    child: Card(
                      color: Colors.white30,

                      child: ListTile(
                        title: TextFormField(
                          decoration: InputDecoration(
                            label: Text("Date",style: TextStyle(
                                color: Colors.grey

                            ),),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none
                            ),
                          ),
                        ),


                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Card(
                    color:Colors.white30,
                    child: ListTile(
                        title: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("Product",style: TextStyle(
                              color: Colors.grey
                          ),),
                        ),
                        trailing: Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.grey,)
                    ),),

                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text("Payment Type",style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                      ),),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                        child: CheckboxListTile(
                          title: Text("Full Payment"),
                          value: ischeck1,
                          onChanged: (bool? value){
                            setState(() {
                              ischeck1 = value ?? false;

                            });

                          },
                          activeColor: Colors.green,
                          checkColor: Colors.white,
                          controlAffinity: ListTileControlAffinity.leading,
                        )
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                        child: CheckboxListTile(
                          title: Text("Full Payment"),
                          value: ischeck2,
                          onChanged: (bool? value){
                            setState(() {
                              ischeck2 = value ?? false;

                            });

                          },
                          activeColor: Colors.green,
                          checkColor: Colors.white,
                          controlAffinity: ListTileControlAffinity.leading,
                        )
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                        child: CheckboxListTile(
                          title: Text("Full Payment"),
                          value: ischeck3,
                          onChanged: (bool? value){
                            setState(() {
                              ischeck3 = value ?? false;

                            });

                          },
                          activeColor: Colors.green,
                          checkColor: Colors.white,
                          controlAffinity: ListTileControlAffinity.leading,
                        )
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(child: OutlinedButton(
                          style: ButtonStyle(

                              side: MaterialStateProperty.all(
                                BorderSide(color: Colors.blueAccent,
                                    width: 3),

                              )
                          ),
                          onPressed: (){}, child: Text("Reset",style:
                      TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue

                      ),)
                      )),

                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue

                            ),
                            onPressed: (){}, child:Text("Search",style:
                        TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white

                        ),) ),
                      ),

                    ],
                  )
                ],
              ),

            ),
            SizedBox(
              height: 10,
            )
          ],
        ),
      ),
    ));
  }

  bool ishoow = false;
  Color _color = Colors.black;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(a,style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),),
          actions: [
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(onPressed: (){
                  setState(() {
                    _color = _color == Colors.green ? Colors.black : Colors.green;
                    if(ishoow == false){
                      ishoow = true;
                    }else{
                      ishoow = false;
                    }
                  });
                }, icon: Icon(Icons.search,color: _color,))
            ),
          ],
          bottom: TabBar(
              tabs: [
                IconButton(onPressed: (){

                  a = "Follow up";

                }, icon: Icon(Icons.refresh)),
                IconButton(onPressed: (){
                  setState(() {
                    a = "Payment Completed";
                  });
                }, icon: Icon(Icons.calendar_today)),
                IconButton(onPressed: (){
                  a = "Sale Closed";
                }, icon: FaIcon(FontAwesomeIcons.ticketAlt))
          ]),
        ),
        body:

            Column(
              children: [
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

                                trailing: InkWell(onTap:(){

                                  showbottomsheetcontent(null);

                                },
                                    child: Icon(Icons.filter_list)),
                              ),
                            ),
                          )
                      )

                  ),
                ),
                Flexible(
                  child: TabBarView(children:[
                      Staus_page(),
                      Det_page(),
                    Last_status()


                            ]
                            ),
                ),
              ],
            )

        )





      );

  }
}
