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
        final List<Destination> d = [
          Destination(name: "Home", icon: Icons.home),
          Destination(name: "Explore", icon: Icons.explore),
          Destination(name: "Bookings", icon: Icons.book),
          Destination(name: "Profile", icon: Icons.person),
        ];
        final width = MediaQuery.sizeOf(context).width;
        if (width < 600) {
          return MobileLayout(destinations: d);
        }
        return DesktopLayout(destinations: d);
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

class MobileLayout extends StatelessWidget{
 
 final List<Destination> destinations;

  const MobileLayout({
    super.key,
    required this.destinations,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> navItems = [];
    for (Destination destination in destinations) {
      navItems.add(
        Expanded(
          child: ListTile(
            leading: Icon(destination.icon),
            title: Text(destination.name),
          ),
        ),
      );
    }
    return Scaffold(
    bottomNavigationBar: BottomAppBar(
    child: Row(
      children: navItems,
    ),
    ),
    );
}

}

class DesktopLayout extends StatelessWidget{
   
 final List<Destination> destinations;
 
  const DesktopLayout({
    super.key,
    required this.destinations,
  });
  @override
  Widget build(BuildContext context) {

     List<Widget> navItems = [];
     for (Destination destination in destinations) {
     navItems.add(
     ListTile(
      leading: Icon(destination.icon),
      title: Text(destination.name),
    ),
  );
     }


  return Scaffold(
    body: Row(
  children: [
    SizedBox(
      width: 200,
      child: Column(
        children: navItems,
      ),
    ),
    Expanded(
      child: Center(
        child: Text("Content Area"),
      ),
    ),
  ],
    ),
  );

  }
}


