import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:untitled1/Create%20lead.dart';
import 'package:untitled1/Dashboard/dashboard_home.dart';
import 'package:untitled1/leads/lead%20deails.dart';
class lead_page extends StatefulWidget {
  const lead_page({super.key});

  @override
  State<lead_page> createState() => _lead_pageState();
}

Color _color = Colors.black;

bool isshow = false;
bool isstatus = false;
bool _ischeakbox3 = false;
bool _ischeakbox2= true;
bool _ischeakbox1 = false;
bool _text1 = true;
bool _text2 = false;



class _lead_pageState extends State<lead_page> {


  void showbottomsheetcontent(int? id)async{
    showModalBottomSheet(
        elevation: 1,
        isScrollControlled: true,
        context: context, builder: (_)=>SafeArea(
      child: SingleChildScrollView(
        child: Column(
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
                            label: Text("Start Date",style: TextStyle(
                              color: Colors.grey

                            ),),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none
                            ),
                          ),
                        ),
                          
                        leading: Icon(Icons.calendar_month_rounded,color: Colors.grey,),
                        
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
                            label: Text("End Date",style: TextStyle(
                                color: Colors.grey

                            ),),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none
                            ),
                          ),
                        ),

                        leading: Icon(Icons.calendar_month_rounded,color: Colors.grey,),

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
                          child: Text("Status",style: TextStyle(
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
  void showbottomsheetcontent2(int? id)async{
    showModalBottomSheet(
        elevation: 1,
        isScrollControlled: true,
        context: context, builder: (_)=>SafeArea(
      child: SingleChildScrollView(
        child: Column(
         children: [
           SizedBox(
             height: 10,
           ),
           Center(
             child: Text("Change Status",style: TextStyle(
               fontWeight: FontWeight.bold,
               fontSize: 20,
               color: Colors.black
             ),),
           ),
           SizedBox(
             height: 10,
           ),
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Card(
               color:Colors.white10,
               child: ListTile(
                   title: Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Text("Product"),
                   ),
                   trailing: InkWell(
                       onTap: (){
                         showbottomsheetcontent1(null);
                       },
                       child: Icon(Icons.arrow_drop_down_circle_outlined))
               ),),
           ),

           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Card(
               child: CheckboxListTile(
                   title: Text("Full Payment"),
                   value: _ischeakbox1,
                   onChanged: (bool? value){
                     setState(() {
                       _ischeakbox1 = value ?? false;
                       if(_ischeakbox1 == true){
                         _ischeakbox2 = false;
                         _ischeakbox3 = false;
                         _text1 = false;
                         _text2 = false;
                       }
                     });

                   },
               activeColor: Colors.green,
                 checkColor: Colors.white,
                 controlAffinity: ListTileControlAffinity.leading,
               )
             ),
           ),

           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Card(
                 child: CheckboxListTile(
                   title: Text("Partial Payment"),
                   value: _ischeakbox2,
                   onChanged: (bool? value){
                     setState(() {
                       _ischeakbox2 = value ?? false;
                       if(_ischeakbox2 == true){
                         _ischeakbox1 = false;
                         _ischeakbox3 = false;
                         _text2 = false;
                         _text1 = true;

                       }

                     });

                   },
                   activeColor: Colors.green,
                   checkColor: Colors.white,
                   controlAffinity: ListTileControlAffinity.leading,
                 )
             ),
           ),

           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Card(
                 child: CheckboxListTile(
                   title: Text("Offile Payment"),
                   value: _ischeakbox3,
                   onChanged: (bool? value){
                     setState(() {
                       _ischeakbox3 = value ?? false;
                       if(_ischeakbox3 == true){
                         _ischeakbox1 = false;
                         _ischeakbox2 = false;
                         _text1 = false;
                         _text2 =true;
                       }

                     });

                   },
                   activeColor: Colors.green,
                   checkColor: Colors.white,
                   controlAffinity: ListTileControlAffinity.leading,
                 )
             ),
           ),





           Visibility(
             visible:_text1 ,

               child: Column(
                 children: [
                   Text("Partial Payment",style: TextStyle(
                     fontSize: 20,
                     fontWeight: FontWeight.bold,
                     color: Colors.orangeAccent
                   ),),
                   Text("The remaining payment must be paid in 3 days. Faiture inn fulfillig the "
                       "payment will result in a fine of Ruppes 100/day.",style: TextStyle(
                       fontSize: 20,
                       color: Colors.orangeAccent
                   ),)
                 ],


           )),

           Visibility(
               visible:_text2,

               child: Column(
                 children: [
                   Text("offline Payment",style: TextStyle(
                       fontSize: 20,
                       fontWeight: FontWeight.bold,
                       color: Colors.orangeAccent
                   ),),
                   Text("Payments that made offline won't be approved until "
                       "accounts verify them",style: TextStyle(
                       fontSize: 20,
                       color: Colors.orangeAccent
                   ),)
                 ],


               )),




           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Row(
               children: [
                 Expanded(child: OutlinedButton(
                     style: ButtonStyle(

                         side: MaterialStateProperty.all(
                           BorderSide(color: Colors.blueAccent,
                               width: 3),

                         )
                     ),
                     onPressed: (){}, child: Text("Cancel",style:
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
                       onPressed: (){}, child:Text("Continue",style:
                   TextStyle(
                       fontSize: 20,
                       fontWeight: FontWeight.bold,
                       color: Colors.white

                   ),) ),
                 ),

               ],
             ),
           )

         ],
        ),
      ),
    ));
  }

  void showbottomsheetcontent1(int? id)async{
    showModalBottomSheet(
        elevation: 1,
        isScrollControlled: true,
        context: context, builder: (_)=>SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 10,
            ),
            Center(
              child: Text("Choose status",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Phone Switched Off",style: TextStyle(
                  fontSize: 20,
                  color: Colors.black
              ),),
            ),
            Divider(
              color: Colors.grey,
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Didn't Pickup",style: TextStyle(
                  fontSize: 20,
                  color: Colors.black
              ),),
            ),
            Divider(
              color: Colors.grey,
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                onTap: (){
                  setState(() {
                    showbottomsheetcontent2(null);
                   // Navigator.of(context).pop();
                  });


                },
                child: Text("Success",style: TextStyle(
                    fontSize: 20,
                    color: Colors.black
                ),),
              ),
            ),
            Divider(
              color: Colors.grey,
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Option 4",style: TextStyle(
                  fontSize: 20,
                  color: Colors.black
              ),),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Lead",style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold
        ),),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: (){
              setState(() {

                _color = _color == Colors.green ? Colors.black : Colors.green;




                if(isshow == false){
                  isshow = true;
                }else{
                  isshow = false;
                }
              });
            }, icon: Icon(Icons.search,color: _color,))
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (Context)=>create_lead()));
            }, icon:Icon(Icons.add,size: 25,weight: 10,) )
          ),
        ],
      ),
      body: SafeArea(
          child:
          ListView( // Outer ListView
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Visibility(
                      visible: isshow,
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


                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: (){
                      setState(() {
                        isstatus = isstatus == false ? true : false;
                      });
                    },
                    child: Card(
                      child: ListTile(

                          title:Column(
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
                                        Navigator.push(context, MaterialPageRoute(builder: (context)=> lead_details()));
                                      },
                                      child: Icon(Icons.arrow_circle_right,color: Colors.grey,))

                                ],
                              ),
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
                                      SizedBox(
                                        width: 10,
                                      ),

                                      Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: Colors.lightGreen
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text("New lead",style: TextStyle(
                                              fontSize: 10,
                                              color: Colors.white,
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
                                            color: Colors.blueAccent
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: FaIcon(FontAwesomeIcons.facebook,color: Colors.white,)
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ]
                          ),

                          subtitle:Column(
                            children: [
                              Row(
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
                              ),
                              Visibility(
                                  visible: isstatus,
                                  child: Card(
                                    color:Colors.white10,
                                    child: ListTile(
                                    title: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text("Status"),
                                    ),
                                    trailing: InkWell(
                                        onTap: (){
                                          showbottomsheetcontent1(null);
                                        },
                                        child: Icon(Icons.arrow_drop_down_circle_outlined))
                                  ),),
                              )
                            ],
                          )

                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child: ListTile(
                  
                        title:Column(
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

                                      Navigator.push(context, MaterialPageRoute(builder: (context)=> lead_details()));
                                    },
                                    child: Icon(Icons.arrow_circle_right,color: Colors.grey,))
                  
                              ],
                            ),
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
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          color: Colors.lightGreen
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
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          color: Colors.pink
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(Icons.camera_alt_outlined,color: Colors.white,)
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
                                      child: Icon(Icons.whatshot,color: Colors.white,),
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
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child: ListTile(
                  
                        title:Column(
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

                                      Navigator.push(context, MaterialPageRoute(builder: (context)=> lead_details()));
                                    },
                                    child: Icon(Icons.arrow_circle_right,color: Colors.grey,))
                  
                              ],
                            ),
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
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          color: Colors.purple
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: FaIcon(FontAwesomeIcons.earth,color: Colors.white,)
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
                                      child: Icon(Icons.whatshot,color: Colors.white,),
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
                ),


                SizedBox(
                  height: 1100,
                  child: ListView.builder(
                    itemCount: 20,
                    itemBuilder: (context, index) {
                      return   Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          child: ListTile(

                              title:Column(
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

                                            Navigator.push(context, MaterialPageRoute(builder: (context)=> lead_details()));
                                          },
                                          child: Icon(Icons.arrow_circle_right,color: Colors.grey,))


                                    ],
                                  ),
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
                                            child:FaIcon(FontAwesomeIcons.whatsapp,color: Colors.white,)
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
                      );
                    },
                  ),
                ),
                // ),
              ])
      ) ,
    );
  }
}

