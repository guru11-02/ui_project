import 'package:flutter/material.dart';
import 'package:untitled1/Dashboard/Dashboard_page.dart';

class login_page extends StatefulWidget {
  const login_page({super.key});

  @override
  State<login_page> createState() => _login_pageState();
}

String imagepath = "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSP0--x5NqEbVHWVAi-B4nrmhOwuY_nGFUKv5Nf4JyTqAnDMhe6Rh19hzJYZIOjWadmzVE&usqp=CAU";


class _login_pageState extends State<login_page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 150,
              child: Image.network(imagepath,
                fit: BoxFit.fill,),
            ),


            SizedBox(
                height: 150,

                child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQsWcS1ghn51nFE1wrKwFVuz5MZ8wIAdes47o_1eNxLsRjmz8t1")),

            Text("Welcome to INMAKES!",style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold
            ),),
            Text("signin in to continue",style: TextStyle(
                fontSize: 18,
                color: Colors.grey
            ),),
            SizedBox(
              height: 50,
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: TextFormField(
                decoration: InputDecoration(


                    filled: true,
                    fillColor: Colors.black12,
                    label: Text("User email"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide:BorderSide.none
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
            //

            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: TextFormField(

                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.black12,

                   label: Text("Password"),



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



            //

            InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard()));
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
                      child: Text("Log in",style: TextStyle(
                          fontSize: 20,
                          color: Colors.white
                      ),),
                    )
                ),
              ),
            ),

            Text("Forgot Password",style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 30, 160, 35)
            ),),



          ],
        ),
      ),
    );
  }
}