import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';

class MasjidDetail extends StatefulWidget {
  const MasjidDetail({super.key});

  @override
  State<MasjidDetail> createState() => _MasjidDetailState();
}

class _MasjidDetailState extends State<MasjidDetail> {
  late int index;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    index = args['index'] as int;
  }

  @override
  Widget build(BuildContext context) {
    final masjid = masjidList[index];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            floating: false,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppStyles.primary,
                  ),
                  child: const Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(masjid['image'], fit: BoxFit.cover),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(masjid['place'], style: AppStyles.headLineStyle1),
                    const SizedBox(height: 8),
                    Text(masjid['destination'], style: AppStyles.headLineStyle2),
                    const SizedBox(height: 12),
                    Text(masjid['address'], style: AppStyles.textStyle),
                    const SizedBox(height: 20),
                    Text(
                      'More photos',
                      style: AppStyles.headLineStyle2,
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}