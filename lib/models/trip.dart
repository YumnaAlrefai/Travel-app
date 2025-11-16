enum Season { Winter, Spring, Summer, Autumn }

enum TripType { Exploration, Recovery, Activities, Therapy }

class Trip {
  final String id;
  final String title;
  final String imageUrl;
  final int duration;
  final List<String> categories;
  final List<String> activities;
  final List<String> program;
  final Season season;
  final TripType tripType;
  final bool isInSummer;
  final bool isInWinter;
  final bool isForFamilies;

  const Trip({required this.id, required this.title, required this.imageUrl, required this.duration, required this.categories, required this.activities, required this.program, required this.season, required this.tripType, required this.isInSummer, required this.isInWinter, required this.isForFamilies});

}
