import 'package:flutter/material.dart';
import 'package:news_app/core/app_text_styles.dart';
import 'package:news_app/features/details/details_screen.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';

class Articles extends StatelessWidget {
  const Articles({super.key, required this.state});
  final HomeSuccess state;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 10,
      child: ListView.separated(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return DetailsScreen(model: state.model[index + 1]);
                  },
                ),
              );
            },
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    "${state.model[index + 1].urlToImage}",
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 100,
                      height: 70,
                      color: Colors.grey.shade200,
                      child: const Icon(
                        Icons.image_not_supported,
                        color: Colors.grey,
                      ),
                    ),
                    fit: BoxFit.cover,
                    width: 148,
                    height: 70,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.model[index + 1].author ?? "Unknown",
                        style: AppTextStyles.kText12Black,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        state.model[index + 1].title ?? "",
                        style: AppTextStyles.kText12Black,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 3),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          state.model[index + 1].publishedAt ?? "",
                          style: AppTextStyles.kText10Grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(height: 15),
        itemCount: state.model.length - 1,
      ),
    );
  }
}
