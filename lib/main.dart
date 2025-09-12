import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whatsapp/pages/auth/login.dart';
import 'package:whatsapp/pages/home/home.dart';
import 'package:whatsapp/providers/auth.dart';
import 'package:whatsapp/providers/user.dart';

void main() {
  runApp(MultiProvider(
  providers: [ChangeNotifierProvider(
    create: (_) => UserProvider()
    ),
    ChangeNotifierProvider(
    create: (_) => AuthProvider()
    )
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whatsapp',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 21, 200, 81)),
      ),
      home: const HomeScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
 
  

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
      ),
      body: Center(
        
        child: Padding(padding: EdgeInsetsGeometry.all(20),
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: <Widget>[
            Image.asset('images/whatsapp.png', width: 500,),

            Text(
              
              'Bienvenu sur whatsapp',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const Text(textAlign: TextAlign.center,'Veuillez lire notre politique de confidentialité. Appuyez sur "Accepter et Continuer" pour accepter les conditions d\'utilisation'),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>LoginScreen()),
                  
                );
              } , 
              style: ButtonStyle(backgroundColor: WidgetStateProperty.all( Color.fromARGB(255, 24, 199, 53))),
              child: Text('Accepter et Continuer'),
              ),
          ],
        ),
        )

      ),
      
    );
  }
}