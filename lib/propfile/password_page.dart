import 'package:flutter/material.dart';
class password_page extends StatefulWidget {
  const password_page({super.key});

  @override
  State<password_page> createState() => _password_pageState();
}

class _password_pageState extends State<password_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile",style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
        ),),
        centerTitle: true,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Card(
            child: ListTile(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Change password",style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                    ),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Change the password you use to sign in.",
                      style: TextStyle(
                        fontSize: 18,
                      ),),
                  )


                ],
              ),
              subtitle: Column(
                children: [
                  Card(
                    child: TextFormField(
                      decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.black12,
                          label: Text("New password"),

                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none
                        ),
                      ),

                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),

                    Card(
                      child: TextFormField(
                        decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.black12,
                            label: Text("Confirm new password"),
                              border: OutlineInputBorder(
                                 borderRadius: BorderRadius.circular(10),
                                 borderSide: BorderSide.none
                                ),

                        ),

                      ),
                    ),

                ],
              ),
            ),
          ),

          SizedBox(
            height: 70,
            child: InkWell(
              onTap: (){
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                child: Container(
                    height: 40,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                        color: const Color.fromARGB(255, 1, 17, 46)
                    ),
                    child: Center(
                      child: Text("Submit",style: TextStyle(
                          fontSize: 20,
                          color: Colors.white
                      ),),
                    )
                ),
              ),
            ),
          ),



        ],
      ),
    );
  }
}