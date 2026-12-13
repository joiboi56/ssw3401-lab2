import 'package:ssw3401_lab2/base/res/media.dart';

/// A "model" class describes what information one mosque has.
/// Using a class (instead of a Map) lets Flutter warn us about spelling mistakes.
class Masjid {
  final String name;
  final String city;
  final String image;
  final String address;
  final String about;
  final String entry; // entry fee information
  final List<TransitStep> transit; // public transport guide, in order
  final String driveTip;

  const Masjid({
    required this.name,
    required this.city,
    required this.image,
    required this.address,
    required this.about,
    required this.entry,
    required this.transit,
    required this.driveTip,
  });

  /// The text we send to Google Maps / Waze so it can find the mosque.
  String get mapsQuery => '$name, $address';
}

/// The kind of transport, used to choose the correct icon.
enum TransitType { train, bus, taxi, walk }

/// One step of a public transport journey, e.g. "take the train to ...".
class TransitStep {
  final TransitType type;
  final String title;
  final String detail;

  const TransitStep(this.type, this.title, this.detail);
}

// NOTE: this is a starter guide (checked December 2026). Train and bus services
// change, so the app also opens Google Maps for the live route and timetable.
const List<Masjid> masjidList = [
  Masjid(
    name: 'Masjid Negara',
    city: 'Kuala Lumpur',
    image: AppMedia.negara,
    address: 'Jalan Perdana, Tasik Perdana, 50480 Kuala Lumpur',
    about: 'The National Mosque of Malaysia, known for its star-shaped '
        'blue-green roof and tall minaret.',
    entry: 'Free entry',
    transit: [
      TransitStep(TransitType.train, 'KTM Komuter to Kuala Lumpur station',
          'The closest rail station to the mosque.'),
      TransitStep(TransitType.walk, 'Short walk to the mosque',
          'Follow Google Maps for the pedestrian route.'),
      TransitStep(TransitType.train, 'Other option: LRT to Pasar Seni',
          'About 2 km away, so walk or take a short e-hailing ride.'),
    ],
    driveTip: 'City centre traffic is heavy at peak hours and around Friday '
        'prayers. Allow extra time to park.',
  ),
  Masjid(
    name: 'Masjid Putra',
    city: 'Putrajaya',
    image: AppMedia.putra,
    address: 'Persiaran Persekutuan, Presint 1, 62502 Putrajaya',
    about: 'The pink-domed mosque beside Putrajaya Lake and Dataran Putra.',
    entry: 'Free entry',
    transit: [
      TransitStep(TransitType.train, 'Train to Putrajaya Sentral',
          'MRT Putrajaya Line, or KLIA Transit.'),
      TransitStep(TransitType.bus, 'Nadi Putra bus to Dataran Putra',
          'Check the current bus number at the terminal.'),
      TransitStep(TransitType.taxi, 'Or take e-hailing / taxi',
          'The quickest way from Putrajaya Sentral.'),
    ],
    driveTip: 'Set your navigation to Dataran Putra. Weekends can be busy '
        'with visitors.',
  ),
  Masjid(
    name: 'Masjid Biru',
    city: 'Shah Alam',
    image: AppMedia.biru,
    address: 'Persiaran Masjid, Seksyen 14, 40000 Shah Alam',
    about: 'Sultan Salahuddin Abdul Aziz Shah Mosque, famous for its large '
        'blue dome and four minarets.',
    entry: 'Free entry',
    transit: [
      TransitStep(TransitType.train, 'LRT Shah Alam Line to Dato\' Menteri',
          'Station SA12, opened in June 2026.'),
      TransitStep(TransitType.taxi, 'Short bus or e-hailing ride',
          'Check Google Maps for walking and bus choices.'),
    ],
    driveTip: 'Easy to reach from the Federal Highway. Follow signs to '
        'Seksyen 14.',
  ),
  Masjid(
    name: 'Masjid Kristal',
    city: 'Kuala Terengganu',
    image: AppMedia.kristal,
    address: 'Taman Tamadun Islam, Pulau Wan Man, 21100 Kuala Terengganu',
    about: 'A glass and steel mosque on the Terengganu River, inside the '
        'Islamic Civilisation Park.',
    entry: 'Check park entry fee',
    transit: [
      TransitStep(TransitType.bus, 'Long distance: go to Kuala Terengganu',
          'Express bus, or a flight if you are coming from far away.'),
      TransitStep(TransitType.bus, 'Bus to Taman Tamadun Islam',
          'Check the latest local or tourist bus timetable.'),
      TransitStep(TransitType.taxi, 'Or take e-hailing / taxi',
          'Direct from the city centre or airport.'),
    ],
    driveTip: 'From the Klang Valley this is a long drive. Plan rest stops '
        'and check the park opening hours.',
  ),
];
