import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 16, 105, 179),
          brightness: Brightness.light,
        ),
          textTheme: TextTheme(
          displayLarge: GoogleFonts.aguafinaScript(fontSize: 70, color: Colors.blue,),
          titleLarge: GoogleFonts.roboto(fontSize: 50, color: Colors.purple,),
          bodyMedium: GoogleFonts.aldrich(fontSize: 30, color: Colors.pink,),
          ), ),

     home: Builder(
      builder: (context) {
        return Scaffold(
          body: Center(
            child: Text(
              destination.name,
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
        );
      },
      ),
       
    );
  }
}


class Destination {
final String name;
final IconData icon;

  Destination({
    required this.name,
    required this.icon,
  });
}

final destination = Destination(
    name: 'California',
    icon: Icons.beach_access,
  );

class TravelDeal{
final String title;
final double price;
final String description;
final bool isPremium;

  TravelDeal({
    required this.title,
    required this.price,
    required this.description,
    required this.isPremium,
  });
}



