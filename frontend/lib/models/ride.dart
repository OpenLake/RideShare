class Ride{
  final String source;
  final String destination;
  final String date;
  final String time;
  final String mode;
  final int? seats;

  Ride({
    required this.source,
    required this.destination,
    required this.date,
    required this.time,
    required this.mode,
    this.seats,
  });
}