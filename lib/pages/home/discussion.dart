// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whatsapp/providers/user.dart';

class DiscussionPage extends StatefulWidget {
  const DiscussionPage({super.key});

  @override
  State<DiscussionPage> createState() => _DiscussionPageState();
}

class _DiscussionPageState extends State<DiscussionPage> {
 
  @override
 
  Widget build(BuildContext context) {
    return Column(
      children: [
      Expanded(
        child: Consumer<UserProvider>(builder: (context,provider,child) {
          if(provider.users.isEmpty){
            return Center(
              child: const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                      ),
            );
          }else{
           return ListView.builder(
            itemCount: provider.users.length,
            itemBuilder: (context,index){
              final user =provider.users[index];
              return ListTile(
                leading: Icon(Icons.person),
                title: Text(user.name),
                subtitle: Text(user.email),
                trailing: Text(user.phone_number),
                

                
                );
            }
            );
          }
         
        },)
        
        )
       
      ],
    );
  }
}