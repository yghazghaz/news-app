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

  bool network = true;
  List<Articles> newsList = [];
  bool isLoading = false;
  String? error;

  _getNews() async {
    setState(() {
      isLoading = true;
    });
    final result = await HomeApi.evreyThing();
    print("$result 23456789");
    isLoading = false;
    switch (result) {
      case ApiSuccess<ApiModel>():
        newsList = result.data.articles ?? [];

        print("${newsList[0].title}asssssssssssssssssssss");
      case ApiError<ApiModel>():
        network = false;
        error = result.failure.toString();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Scaffold(
            body: Center(child: CircularProgressIndicator(color: Colors.black)),
          )
        : network
        ? Scaffold(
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
          )
        : Scaffold(
            body: Center(
              child: Container(child: Text("Network Failed try again")),
            ),
          );
  }
}
