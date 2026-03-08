import 'package:flutter/material.dart';
import 'widgets/trip_activity_list.dart';
import 'widgets/activity_list.dart';
import 'widgets/trip_overview.dart';
import '../../data/data.dart' as data;
import '../../models/activity.model.dart';
import '../../models/trip.model.dart';

class City extends StatefulWidget {
  final List<Activity> activities = data.activities;

  City({super.key});

  @override
  State<City> createState() => _CityState();
}

class _CityState extends State<City> {
  late Trip myTrip;
  late int index;

  // Méthode appelée une seule fois lors de la création du widget
  @override
  void initState() {
    super.initState();
    myTrip = Trip(activities: [], city: 'Paris', date: null);
    index = 0;
  }

  // Ouvre le calendrier pour choisir une date
  void setDate() {
    showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      initialDate: DateTime.now().add(const Duration(days: 1)),
      lastDate: DateTime(2026, 12, 31),
    ).then((newDate) {
      if (newDate != null) {
        setState(() {
          myTrip.date = newDate;
        });
      }
    });
  }

  // Change la vue affichée selon l'onglet sélectionné
  void switchIndex(int newIndex) {
    setState(() {
      index = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.chevron_left),
        title: const Text('Organisation du voyage'),
        actions: const [Icon(Icons.more_vert)],
      ),
      body: Column(
        children: [
          TripOverview(myTrip: myTrip, setDate: setDate),
          Expanded(
            child: index == 0
                ? ActivityList(activities: widget.activities)
                : const TripActivityList(),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Découverte'),
          BottomNavigationBarItem(icon: Icon(Icons.stars), label: 'Mes activités'),
        ],
        onTap: switchIndex,
      ),
    );
  }
}
