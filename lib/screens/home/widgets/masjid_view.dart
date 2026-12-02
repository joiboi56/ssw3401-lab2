import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';

class MasjidView extends StatelessWidget {
  final Map<String, dynamic> masjid;
  const MasjidView({super.key, required this.masjid});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      padding: const EdgeInsets.all(8),
      width: size.width * 0.6,
      height: 350,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: AppStyles.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(masjid['image']),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              masjid['place'],
              style: AppStyles.headLineStyle1.copyWith(color: AppStyles.kaki),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              masjid['destination'],
              style: AppStyles.headLineStyle3.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              'RM${masjid['price']}/visit',
              style: AppStyles.headLineStyle1.copyWith(color: AppStyles.kaki),
            ),
          ),
        ],
      ),
    );
  }
}