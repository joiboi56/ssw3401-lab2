import 'package:ssw3401_lab2/base/res/media.dart';

List<Map<String, dynamic>> visitList = [
  {
    'from': {'code': 'KL', 'name': 'Kuala Lumpur'},
    'to': {'code': 'PJY', 'name': 'Putrajaya'},
    'time': '45M',
    'date': '1 MAY',
    'departure': '08:00 AM',
    'number': 23,
  },
  {
    'from': {'code': 'SA', 'name': 'Shah Alam'},
    'to': {'code': 'TGN', 'name': 'Terengganu'},
    'time': '4H 30M',
    'date': '10 MAY',
    'departure': '09:00 AM',
    'number': 45,
  },
];

List<Map<String, dynamic>> masjidList = [
  {
    'image': AppMedia.negara,
    'place': 'Masjid Negara',
    'destination': 'Kuala Lumpur',
    'address': 'Jalan Perdana, Tasik Perdana, 50480 Kuala Lumpur',
    'price': 0,
  },
  {
    'image': AppMedia.putra,
    'place': 'Masjid Putra',
    'destination': 'Putrajaya',
    'address': 'Persiaran Persekutuan, Presint 1, 62502 Putrajaya',
    'price': 0,
  },
  {
    'image': AppMedia.biru,
    'place': 'Masjid Biru',
    'destination': 'Shah Alam',
    'address': 'Persiaran Masjid, Seksyen 14, 40000 Shah Alam',
    'price': 0,
  },
  {
    'image': AppMedia.kristal,
    'place': 'Masjid Kristal',
    'destination': 'Terengganu',
    'address': 'Taman Tamadun Islam, Pulau Wan Man, 21100 Kuala Terengganu',
    'price': 10,
  },
];