import 'package:flutter/material.dart';
import '../models/ride.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final rides = [
      Ride(
        source: "IIT Bhilai",
        destination: "Raipur Airport",
        date: "24 Aug",
        time: "08:30 AM",
        mode: "Cab",
        seats: 3,
      ),
      Ride(
        source: "Raipur",
        destination: "Durg Junction",
        date: "24 Aug",
        time: "06:00 PM",
        mode: "Train", // seats null = unlimited
      ),
      Ride(
        source: "Campus",
        destination: "Raipur City Mall",
        date: "25 Aug",
        time: "05:00 PM",
        mode: "Cab",
        seats: 2,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("IIT Bhilai Rides"),
      ),
      body: ListView.builder(
        itemCount: rides.length,
        itemBuilder: (context, index) {
          final ride = rides[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.directions_car),
              title: Text("${ride.source} → ${ride.destination}"),
              subtitle: Text("${ride.date}, ${ride.time}\nMode: ${ride.mode}"),
              trailing: ride.seats != null
                  ? Text("Seats: ${ride.seats}")
                  : const Text("∞"),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // later: open PostRidePage
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
