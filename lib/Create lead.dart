import 'package:flutter/material.dart';
class create_lead extends StatefulWidget {
  const create_lead({super.key});

  @override
  State<create_lead> createState() => _create_leadState();
}

class _create_leadState extends State<create_lead> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Crreate Lead",style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold
        ),),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Center(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: TextFormField(

                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black12,

                        label: Text("Date"),



                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                width: 2,
                                color: Colors.green
                            )
                        )
                    ),

                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: TextFormField(

                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black12,

                        label: Text("Name"),



                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                width: 2,
                                color: Colors.green
                            )
                        )
                    ),

                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: TextFormField(

                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black12,

                        label: Text("Phone"),



                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                width: 2,
                                color: Colors.green
                            )
                        )
                    ),

                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: TextFormField(

                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black12,

                        label: Text("Email"),



                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                width: 2,
                                color: Colors.green
                            )
                        )
                    ),

                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: TextFormField(

                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black12,

                        label: Text("Qualification"),



                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                                width: 2,
                                color: Colors.green
                            )
                        )
                    ),

                  ),
                ),
                SizedBox(
                  height: 10,
                ),




              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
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
    );
  }
}
