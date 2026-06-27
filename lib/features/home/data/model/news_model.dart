class ApiModel {
  String? status;
  int? totalResults;
  List<Articles>? articles;

  ApiModel({this.articles, this.status, this.totalResults});

  ApiModel.fromJson(var json) {
    status = json["status"];
    totalResults = json["totalResults"];
    if (json["articles"] != null) {
      articles = [];
      json["articles"].forEach((element) {
        articles!.add(Articles.fromJson(element));
      });
    }
  }
}

class Articles {
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  Articles({
    this.title,
    this.author,
    this.content,
    this.description,
    this.publishedAt,
    this.source,
    this.url,
    this.urlToImage,
  });

  Articles.fromJson(var json) {
    if (json["source"] != null) {
      source = Source.fromJson(json["source"]);
    }
    title = json["title"];

    urlToImage = json["urlToImage"];
    author = json["author"];
    content = json["content"];
    description = json["description"];
    publishedAt = json["publishedAt"];
    url = json["url"];
  }
}

class Source {
  String? id;
  String? name;

  Source({this.id, this.name});

  Source.fromJson(var json) {
    id = json["id"];
    name = json['name'];
  }
}
