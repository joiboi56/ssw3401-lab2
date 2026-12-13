import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';
import 'package:ssw3401_lab2/base/utils/date_format.dart';

/// A row showing one planned visit. Tap it to see the visit pass.
class VisitCard extends StatelessWidget {
  final Visit visit;

  const VisitCard({super.key, required this.visit});

  @override
  Widget build(BuildContext context) {
    final masjid = masjidList[visit.masjidIndex];

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        // ListTile = ready-made layout: leading, title, subtitle, trailing.
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          leading: CircleAvatar(
            backgroundColor: AppStyles.softGreen,
            child: Icon(
              visit.visited ? Icons.check : visit.mode.icon,
              color: AppStyles.primary,
            ),
          ),
          title: Text(masjid.name, style: AppStyles.subheading),
          subtitle: Text(
            '${formatDate(visit.date)}\n${visit.mode.label}',
            style: AppStyles.caption,
          ),
          trailing: const Icon(Icons.qr_code_scanner),
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.visitPass,
            arguments: visit,
          ),
        ),
      ),
    );
  }
}
