
import 'dart:convert';

import 'package:http/http.dart' as http;

abstract class HomeApi {

evreyThing ()async{
  //https://newsapi.org/v2/everything?q=tesla&from=2026-05-22&sortBy=publishedAt&apiKey=3bd2a2efcda3441db2b91793f2af248c
  Uri url =Uri.https("newsapi.org",'/v2/everything',
  {
    "q":"tesla",
    "from":"2026-05-22",
    "sortBy":"publishedAt",
    "apiKey":"3bd2a2efcda3441db2b91793f2af248c"
  });
  var response =await http.get(url);
  String responseString =response.body;
  var json =jsonDecode(responseString);
}


}