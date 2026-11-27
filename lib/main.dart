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
          displayLarge: GoogleFonts.aguafinaScript(
            fontSize: 30,
            color: Colors.blue,
          ),
          titleLarge: GoogleFonts.roboto(fontSize: 20, color: Colors.purple),
          bodyMedium: GoogleFonts.aldrich(fontSize: 15, color: Colors.pink),
        ),
      ),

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

  Destination({required this.name, required this.icon});
}

final destination = Destination(name: 'California', icon: Icons.beach_access);

class TravelDeal {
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

class MobileLayout extends StatelessWidget {
  final List<Destination> destinations;

  const MobileLayout({super.key, required this.destinations});

  @override
  Widget build(BuildContext context) {
    List<Widget> navItems = [];
    for (Destination destination in destinations) {
      navItems.add(
        Expanded(
          child: ListTile(
            leading: Icon(destination.icon),
            //title: Text(destination.name),
          ),
        ),
      );
    }
    return Scaffold(
      body: DealDashboard(),
      bottomNavigationBar: BottomAppBar(child: Row(children: navItems)),
    );
  }
}

class DesktopLayout extends StatelessWidget {
  final List<Destination> destinations;

  const DesktopLayout({super.key, required this.destinations});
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
          SizedBox(width: 200, child: Column(children: navItems)),
          Expanded(child: Center(child: DealDashboard())),
        ],
      ),
    );
  }
}

class DealDashboard extends StatelessWidget {
  DealDashboard({super.key});

  List<TravelDeal> travelDealPlaces = [
    TravelDeal(
      title: "Athens, Greece",
      price: 2200.0,
      description: 'AnGreece island trip is a sunlit escape of whitewashed villages, turquoise waters, and slow, golden evenings by the sea. (Flight Included)',
      isPremium: true,
    ),
    TravelDeal(
      title: "National Park, Wyoming",
      price: 700.0,
      description: "Offers hiking, kayaking, and wildlife viewing.",
      isPremium: false,
    ),
    TravelDeal(
      title: "South Padre Island, Texas",
      price: 600.0,
      description: "Affordable lodging, free fireworks events, and low-cost nature attractions like the Birding & Nature Center",
      isPremium: true,
    ),
    TravelDeal(
      title: "South Padre Island, Texas",
      price: 600.0,
      description: "Affordable lodging, free fireworks events, and low-cost nature attractions like the Birding & Nature Center",
      isPremium: false,
    ),
    TravelDeal(
      title: "South Padre Island, Texas",
      price: 600.0,
      description: "Affordable lodging, free fireworks events, and low-cost nature attractions like the Birding & Nature Center",
      isPremium: false,
    ),
    TravelDeal(
      title: "South Padre Island, Texas",
      price: 600.0,
      description: "Affordable lodging, free fireworks events, and low-cost nature attractions like the Birding & Nature Center",
      isPremium: true,
    ),
    TravelDeal(
      title: "South Padre Island, Texas",
      price: 600.0,
      description: "Affordable lodging, free fireworks events, and low-cost nature attractions like the Birding & Nature Center",
      isPremium: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final dealCards = travelDealPlaces
              .map((deal) => DealCard(deal: deal))
              .toList();

          if (constraints.maxWidth > 500) {
            return GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(8.0),
              children: dealCards,
            );
          } else {
            return ListView(
              padding: const EdgeInsets.all(8.0),
              children: dealCards,
            );
          }
        },
      ),
    );
  }
}

class DealCard extends StatelessWidget {
  final TravelDeal deal;

  const DealCard({super.key, required this.deal});

  @override
  Widget build(BuildContext context) {
    final containterCard = Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(deal.title, style: Theme.of(context).textTheme.titleLarge),
          Text(
            "\$${deal.price.toStringAsFixed(2)}",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(deal.description),
        ],
      ),
    );

    if (deal.isPremium) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepOrange,
            brightness: Brightness.dark,
          ),
        ),
        child: containterCard,
      );
    }
    return containterCard;
  }
}
