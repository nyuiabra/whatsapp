import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whatsapp/pages/auth/otpcode.dart';
import 'package:whatsapp/providers/user.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
void initState() {
  super.initState();
  final userProvider = Provider.of<UserProvider>(context, listen: false);
 
 userProvider.fetchUsers(); // Récupération initiale des tâches
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
         
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                decoration: InputDecoration(
                  label: Text("E-mail"), 
                  hintText: "saisir l 'email",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                onChanged: (value) {
                  //OK
                },
              ),

              ElevatedButton(
                style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Color(0xFF128C7E))),

                onPressed: () {
                   Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>OtpCodeScreen()),
                  
                );
                } ,
                child: 
                Text( 
                  'Accepter et Continuer',
                  style: TextStyle(color: Color(0xFFFFFFFF)),
                ),

              ),
            ],
          ),
          
        ),
        
      ),
    );
  }
}
