import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whatsapp/models/user.dart';
import 'package:whatsapp/pages/home/home.dart';
import 'package:whatsapp/providers/auth.dart';

// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:whatsapp_app/pages/auth/profil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;
  int loginState = 0;

  // @override
  // void initState() {
  //   super.initState();
  //   final userProvider = Provider.of<UserProvider>(context, listen: false);
  //   // Récupération initiale des users
  //   print(userProvider.fetchUsers());
  // }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    TextEditingController emailController = TextEditingController();

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                !_isLoading && loginState == -1
                    ? "Information de connexion non valide"
                    : "",
              ),

              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  label: Text("Email"),
                  hintText: "Email",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) {
                  //
                },
              ),
              ElevatedButton(
                onPressed: () async {
                  try {
                    if (!_isLoading && emailController.text != "") {
                      setState(() {
                        _isLoading = true;
                      });
                      UserModel user = UserModel(
                        name: "koffi",
                        email: emailController.text,
                        phone_number: "987654",
                        password: "1234t5",
                      );

                      int mState = await authProvider.login(user);

                      print(await authProvider.login(user));

                      setState(() {
                        loginState = mState;
                        _isLoading = false;
                      });
                    }
                  } catch (e) {
                    setState(() {
                      loginState = -1;
                    });
                    print(e);
                    setState(() {
                      _isLoading = false;
                    });
                  }

                  if (loginState == 1) {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  }
                },

                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.green),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      )
                    : Text(
                        "Suivant",
                        style: TextStyle(
                          color: Color(0XFFFFFFFF),
                          fontSize: 16,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}