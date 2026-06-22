import 'package:flutter/material.dart';
import 'package:news_ieee/core/network/result.dart';
import 'package:news_ieee/features/home/data/api/home_api.dart';
import 'package:news_ieee/features/home/data/model/news_model.dart';
import 'package:news_ieee/features/home/screens/web_screen.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  @override
  void initState() {
    _getNews();
    super.initState();
  }

  List<Articles> newsList = [];
  bool isLoading = false;
  _getNews() async {
    setState(() {
      isLoading = true;
    });
    final result = await HomeApi.evreyThing();
    isLoading = false;
    switch (result) {
      case ApiSuccess<ApiNew>():
        newsList = result.data.articles ?? [];
        print(newsList[0].title);
      case ApiError<ApiNew>():
        Container(child: Text(result.failure));
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Scaffold(
            body: Center(child: CircularProgressIndicator(color: Colors.black)),
          )
        : Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.blue,
              centerTitle: true,
              title: Text("News Api"),
            ),

            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView.builder(
                itemCount: newsList.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WebViewScreen(
                            url: newsList[index].url ?? 'https://newsapi.org',
                            title: newsList[index].title ?? 'News',
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Column(
                        mainAxisAlignment: .start,
                        crossAxisAlignment: .center,
                        children: [
                          Container(
                            width: 400,
                            height: 200,
                            decoration: BoxDecoration(
                              border: Border.all(width: 10),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Image.network(
                              fit: BoxFit.cover,
                              "${newsList[index].urlToImage ?? "https://images.ctfassets.net/ub3bwfd53mwy/5WFv6lEUb1e6kWeP06CLXr/acd328417f24786af98b1750d90813de/4_Image.jpg?w=750"}",
                            ),
                          ),
                          Align(
                            alignment: AlignmentGeometry.centerStart,
                            child: Wrap(
                              clipBehavior: Clip.antiAlias,
                              direction: Axis.vertical,
                              children: [Text(" ${newsList[index].title}")],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
  }
}
