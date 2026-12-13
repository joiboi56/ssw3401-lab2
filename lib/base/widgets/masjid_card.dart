import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/data/app_info_list.dart';
import 'package:ssw3401_lab2/base/data/app_state.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';
import 'package:ssw3401_lab2/base/utils/app_routes.dart';

/// A large photo card for one mosque. Tap it to open the detail page.
/// The name is written on top of the photo, and the heart saves it.
class MasjidCard extends StatelessWidget {
  final int index; // position of the mosque inside masjidList
  final double? width;
  final double height;

  const MasjidCard({
    super.key,
    required this.index,
    this.width,
    this.height = 220,
  });

  @override
  Widget build(BuildContext context) {
    final masjid = masjidList[index];

    return ListenableBuilder(
      listenable: appState, // so the heart icon updates immediately
      builder: (context, _) {
        final saved = appState.favourites.contains(index);

        return GestureDetector(
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.masjidDetail,
            arguments: index, // tells the next page which mosque to show
          ),
          child: Container(
            width: width,
            height: height,
            clipBehavior: Clip.antiAlias, // keeps the photo inside the corners
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              boxShadow: AppStyles.softShadow,
              color: AppStyles.primary,
            ),
            // A Stack places widgets on top of each other.
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Layer 1: the photo
                Image.asset(masjid.image, fit: BoxFit.cover),
                // Layer 2: dark fade at the bottom so white text is readable
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.center,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xDD000000)],
                    ),
                  ),
                ),
                // Layer 3: name and city
                Positioned(
                  left: 14,
                  right: 14,
                  bottom: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        masjid.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppStyles.heading.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              size: 15, color: AppStyles.gold),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              masjid.city,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppStyles.caption
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Layer 4: favourite (heart) button
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton.filled(
                    style: IconButton.styleFrom(backgroundColor: Colors.white),
                    onPressed: () => appState.toggleFavourite(index),
                    icon: Icon(
                      saved ? Icons.favorite : Icons.favorite_border,
                      color: Colors.redAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
