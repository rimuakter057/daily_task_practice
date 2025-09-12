
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';

class NetworkResponse{
  final bool isSuccess;
  final int statusCode;
  final String? errorMessage;
  final Map<String,dynamic>?responseData;
  NetworkResponse({required this.isSuccess,
    required this.statusCode,
     this.errorMessage,
   this.responseData});
}
class NetworkCaller{
static Future  <NetworkResponse> getRequest(String url) async {

try{
   Uri uri=Uri.parse(url);
   debugPrint("uri=============$uri");
   Response response=await get(uri);
   if(response.statusCode==200)
   {
     final decodedData= jsonDecode(response.body);
     debugPrint("decoded data=============$decodedData");
     return NetworkResponse(isSuccess: true,
         statusCode: response.statusCode,
     responseData: decodedData,
     errorMessage: null
     );
   }else if (response.statusCode == 401) {
     return NetworkResponse(
         isSuccess: false, statusCode: response.statusCode);
   }
   else{
     return NetworkResponse(isSuccess: false,
         statusCode: response.statusCode,
     );
   }
}catch(e){
return NetworkResponse(
    isSuccess: false,
    statusCode: -1,
    errorMessage: e.toString(),

);
}
}

static Future <NetworkResponse> postRequest(   {required Map<String, dynamic> body, required String url})async{
  Uri uri=Uri.parse(url);
  Response response=await post(uri,body: body);
  try{
    if(response.statusCode==200){
      final decodedData=jsonDecode(response.body);
      return NetworkResponse(
          isSuccess: true,
          statusCode: response.statusCode,
         errorMessage: null
      );
    }else{
      return NetworkResponse(isSuccess: false, statusCode: response.statusCode,);
    }

  }catch(e){
    return NetworkResponse(isSuccess: false,
        statusCode: -1,
        errorMessage: e.toString()
    );
  }
}
}