import 'package:ecommerce/core/services/network_caller/network_caller.dart';

NetworkCaller getNetworkCaller(){
  return NetworkCaller(
      headers: () => {
        'Content-Type' : 'application/json',
        'Accept' : 'application/json',
      }
  );
}

//UseCase
//getNetworkCaller().getRequest("https://jjjjjdgwg.com.todo");