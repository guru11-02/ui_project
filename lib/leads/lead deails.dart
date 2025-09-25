import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class lead_details extends StatefulWidget {
  const lead_details({super.key});

  @override
  State<lead_details> createState() => _lead_detailsState();
}

class _lead_detailsState extends State<lead_details> {


  void showbottomsheetcontent4(int? id)async{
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
                    child: Text("Add Notes",style: TextStyle(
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
                            hint: Text("data"),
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
                          child: Text("Note type",style: TextStyle(
                              color: Colors.grey
                          ),),
                        ),
                        trailing: Icon(Icons.arrow_drop_down_circle_outlined,color: Colors.grey,)
                    ),),


                  const SizedBox(
                    height: 10,
                  ),
                  Container(

                    child: Card(
                      color: Colors.white30,

                      child: ListTile(
                        title: TextFormField(
                          maxLines: 5,
                          decoration: InputDecoration(
                            label: Text("Note",style: TextStyle(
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


                  Row(
                    children: [
                      Expanded(child: OutlinedButton(
                          style: ButtonStyle(

                              side: MaterialStateProperty.all(
                                BorderSide(color: Colors.blueAccent,
                                    width: 3),

                              )
                          ),
                          onPressed: (){}, child: Text("Close",style:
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
                            onPressed: (){}, child:Text("Save Note",style:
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Lead Details",style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
        ),),
        actions: [
          Padding(
              padding: const EdgeInsets.all(8.0),
              child: IconButton(onPressed: (){
              }, icon:Icon(Icons.edit,size: 25,weight: 10,) )
          ),

        ],
      ),
      body: SingleChildScrollView(

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(

                    decoration: BoxDecoration(
                        color: Colors.black12,
                      borderRadius: BorderRadius.circular(100)
                    ),
                    child: Icon(Icons.person,size: 150,)),
              ),
              Center(
                child: Text("jestin varshase",style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold
                ),),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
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
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: InkWell(
                  onTap: (){
                    showbottomsheetcontent4(null);
                  },
                  child: Container(
                    color: Colors.green,
                    child: ListTile(

                      title:Text("Add note",style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                      ),),
                      subtitle: Text("Add note",style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,

                      ),),
                      trailing: Icon(Icons.arrow_forward,size: 18,color: Colors.white
                        ,),
                    ),
                  ),
                ),
              ),
              Divider(
                color: Colors.grey,
              ),
              
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  child:ListTile(
                    title: Text("Change Lead Status",style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey,
                    ),),
                    subtitle: Text("Phone Switched Off",style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),),
                    trailing: Icon(Icons.arrow_drop_down_circle_rounded,size: 20,),
                  ),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 10
                    ),
                    child: Expanded(
                      child: Column(
                        children: [
                          Text("Email",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("maikusc@gmail.com",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),
                          Text("Qualification",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("Bcom",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),
                          Text("Source",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("Instagram",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),
                          Text("Program",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("Python",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),
                          Text("payment date",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("22.02.2022",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),


                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      right:40,
                      left: 150
                        ),
                    child: Expanded(
                      child: Column(
                        children: [

                          Text("Phone",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("+91 9874562310",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),
                          Text("Place",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("Kollam",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),
                          Text("Status",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("Phone Switched off",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),
                          Text("Payment type",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("Partial Payment",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),
                          Text("",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),),
                          Text("",style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),),
                          const SizedBox(
                            height: 10,
                          ),

                        ],
                      ),
                    ),
                  )
                ],
              ),

              Divider(
                color: Colors.grey,
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Notes",style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                ),),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(5)
                        ),
                        child: Center(

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(Icons.message,color: Colors.white,),
                            )
                        )
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(3)
                      ),
                      child: Column(
                        children: [
                          Row(

                            children: [
                              Text("Note heading",style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold
                              ),),
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.black12
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text("10-10-2021",style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold
                                  ),),
                                ),
                              ),
                            ],
                          ),
                          Text("lorem dsmfmksakfka  ijoadsojf asjf as  jasdoiij if sajfojsoa",style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey
                          ),)

                        ],
                      )
                    )



                ],
                             ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                          decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(5)
                          ),
                          child: Center(

                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(Icons.messenger_outline_sharp,color: Colors.white,),
                              )
                          )
                      ),
                    ),

                    Container(
                        decoration: BoxDecoration(
                            border: Border.all(),
                            borderRadius: BorderRadius.circular(3)
                        ),
                        child: Column(
                          children: [
                            Row(

                              children: [
                                Text("Note heading",style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold
                                ),),
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.black12
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text("10-10-2021",style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold
                                    ),),
                                  ),
                                ),
                              ],
                            ),
                            Text("lorem dsmfmksakfka  ijoadsojf asjf as  jasdoiij if sajfojsoa",style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey
                            ),)

                          ],
                        )
                    )



                  ],
                ),
              ),


            ],
          ),
      ),

    );
  }
}
