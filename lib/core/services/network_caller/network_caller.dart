import 'dart:convert';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
part 'network_response.dart';

class NetworkCaller {
  final Logger _logger = Logger();

  final Map<String, String> Function() headers;

  NetworkCaller ({required this.headers});

  Future<NetworkResponse> getRequest(String url) async {
   try {
     Uri uri = Uri.parse(url);
     _logRequest(url);
     Response response = await get(uri, headers: headers());

     //JSON DECODE
     final decodedJson = jsonDecode(response.body);
     //SUCCESS
     if (response.statusCode == 200) {
       _logResponse(response);
       return NetworkResponse(
         isSuccess: true,
         statusCode: response.statusCode,
         body: decodedJson,
       );
     } else {
       _logResponse(response, isError: true);
       return NetworkResponse(
         isSuccess: false,
         statusCode: response.statusCode,
         body: decodedJson['message'],
       );
     }
     //ERROR MASSAGE
   } catch (e) {
     _logger.e('''URL => $url;
     Massage => e.toString()''');
     return NetworkResponse(
       isSuccess: false,
       statusCode: -1,
       errorMessage: e.toString(),
     );
   }
  }

  // TODO: ADD PATCH, PUT, DELETE Methods


  Future<NetworkResponse> postRequest(String url, {Map<String, dynamic>? body}) async {
   try {
     Uri uri = Uri.parse(url);
     _logRequest(url);
     Response response = await post(uri, body: jsonEncode(body));

     //JSON DECODE
     final decodedJson = jsonDecode(response.body);
     //SUCCESS
     if (response.statusCode == 200 || response.statusCode == 201) {
       _logResponse(response);
       return NetworkResponse(
         isSuccess: true,
         statusCode: response.statusCode,
         body: decodedJson,
       );
     } else {
       _logResponse(response, isError: true);
       return NetworkResponse(
         isSuccess: false,
         statusCode: response.statusCode,
         body: decodedJson['message'],
       );
     }
     //ERROR MASSAGE
   } catch (e) {
     _logger.e('''URL => $url;
     Massage => e.toString()''');
     return NetworkResponse(
       isSuccess: false,
       statusCode: -1,
       errorMessage: e.toString(),
     );
   }
  }

  void _logRequest(String url){
    _logger.i('Request URL:$url');
  }


  void _logResponse(Response response, {bool isError = false}){
    if(isError){
    _logger.e(''' URL => ${response.request!.url} 
    Status Code => ${response.statusCode},
    Headers => ${response.headers},
    Body => ${response.body}''');
    } else{
      _logger.i(''' URL => ${response.request!.url} 
    Status Code => ${response.statusCode},
    Headers => ${response.headers},
    Body => ${response.body}''');
    }
  }

}

