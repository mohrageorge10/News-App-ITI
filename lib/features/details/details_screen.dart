import 'package:flutter/material.dart';
import 'package:news_app/Models/article_model.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/core/app_text_styles.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, required this.model});
  final ArticleModel model;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool isFav = false;
  bool isSaved = false;
  int likes = 204;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        title: const Text("New Detail"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: isSaved ? AppColors.yellow : AppColors.black,
            ),
            onPressed: () {
              setState(() {
                isSaved = !isSaved;
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    widget.model.urlToImage ??
                        'https://www.google.com/imgres?q=images&imgurl=https%3A%2F%2Fimg.magnific.com%2Ffree-photo%2Fcourage-man-jump-through-gap-hill-business-concept-idea_1323-262.jpg%3Fsemt%3Dais_hybrid%26w%3D740%26q%3D80&imgrefurl=https%3A%2F%2Fwww.magnific.com%2Ffree-photos-vectors%2Flife-change&docid=bgfoSqN_phuCKM&tbnid=2F771NtejnF3pM&vet=12ahUKEwjs-fvTp8WVAxVFwQIHHc0YBXwQnPAOegQIORAA..i&w=740&h=494&hcb=2&ved=2ahUKEwjs-fvTp8WVAxVFwQIHHc0YBXwQnPAOegQIORAA',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.model.author ?? "",
                      style: AppTextStyles.kText12BlackBold,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isFav = !isFav;
                        isFav ? likes++ : likes--;
                      });
                    },
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? AppColors.red : AppColors.black,
                      size: 20,
                    ),
                  ),
                  Text("$likes", style: AppTextStyles.kText12BlackBold),
                ],
              ),
              SizedBox(height: 20),
              Text(
                widget.model.publishedAt ?? "",
                style: AppTextStyles.kText12BlackBold,
              ),
              SizedBox(height: 10),
              Text(
                widget.model.title ?? "",
                style: AppTextStyles.kText16BlackBold,
              ),
              SizedBox(height: 30),
              Text(
                widget.model.description ?? "",
                style: AppTextStyles.kText16Black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
