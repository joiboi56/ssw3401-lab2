import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';
import 'package:ssw3401_lab2/screens/home/widgets/masjid_view.dart';

class AllMasjids extends StatelessWidget {
  const AllMasjids({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Masjid')),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
        ),
        itemCount: masjidList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.masjidDetail,
              arguments: {'index': index},
            ),
            child: MasjidView(masjid: masjidList[index]),
          );
        },
      ),
    );
  }
}