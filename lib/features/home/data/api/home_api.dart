import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:news_ieee/features/home/data/model/news_model.dart';

import '../../../../core/network/result.dart';

abstract class HomeApi {
  static Future<ApiResult<ApiModel>> evreyThing() async {
    //https://newsapi.org/v2/everything?q=tesla&from=2026-05-22&sortBy=publishedAt&apiKey=3bd2a2efcda3441db2b91793f2af248c
    try {
      Uri url = Uri.https("newsapi.org", '/v2/everything', {
        "q": "tesla",
        "from": "2026-05-23",
        "sortBy": "publishedAt",
        "apiKey": "3bd2a2efcda3441db2b91793f2af248c",
      });
      var response = await http.get(url);
      String responseString = response.body;
      var json = jsonDecode(responseString);
      var api = ApiModel.fromJson(json);
      log("${api}");
      return ApiSuccess<ApiModel>(api);
    } catch (e) {
      return ApiError(e.toString());
    }
  }
}
