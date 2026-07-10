class ArticleModel {
  String? title;
  String? description;
  String? author;
  String? url;
  String? urlToImage;
  String? publishedAt;

  ArticleModel({
    this.title,
    this.description,
    this.author,
    this.url,
    this.urlToImage,
    this.publishedAt,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {  
    return ArticleModel(
      title: json['title'],
      author: json['author'],
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'],
    );
  }
}

// {
// 			"author": "Dan Lamothe, Victoria Craw",
// 			"title": "U.S. and Iran launch fresh strikes following attacks on commercial ships - The Washington Post",
// 			"description": "Iran said it had targeted more than 80 U.S. military facilities in Bahrain and Kuwait, after the U.S. launched strikes in response to attacks on commercial ships in the Strait of Hormuz.",
// 			"urlToImage": "https://www.washingtonpost.com/wp-apps/imrs.php?src=https://cloudfront-us-east-1.images.arcpublishing.com/wapo/F26UV6RLADSC3ZDJHPQIZV5KGI.JPG&w=1440",
// 			"publishedAt": "2026-07-08T07:48:53Z",
// 		},
