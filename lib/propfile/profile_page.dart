import 'package:flutter/material.dart';

import 'package:untitled1/propfile/password_page.dart';

class pro extends StatefulWidget {
  const pro({super.key});
  @override
  State<pro> createState() => _proState();
}
class _proState extends State<pro> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        centerTitle: true,
        title: Text("Profile",style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
        ),),
      ),
      body:Center(
        child: Column(
          children: [
            SizedBox(
              height: 50,
            ),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                      width: 5,
                      color: Colors.green
                  )
              ),
              child: Icon(Icons.person,size: 200,),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Text("Jane Doe",style: TextStyle(
                  fontSize: 20,fontWeight: FontWeight.bold
              ),),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text("janedoe@gmai.com",style: TextStyle(
                fontSize: 18,
              ),),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: InkWell(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>password_page()));
                },
                child: SizedBox(

                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10,10,10,10),
                      child: ListTile(
                        title:Text("Change Password",style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold
                        ),),
                        subtitle: Text("Secure your account",style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold
                        ),),

                        trailing: Icon(Icons.arrow_forward_ios,color: Colors.grey,),
                      ),
                    ),
                  ),
                ),
              ),
            ),


            Padding(
              padding: EdgeInsets.only(
                left: 10,
                right: 10,
                top: 20,

              ),
              child: InkWell(
                onTap: (){

                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                  child: SizedBox(
                    height: 50,
                    child: Container(
                        height: 40,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                            color: Colors.red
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
              ),
            ),


          ],
        ),
      ),
    );
  }
}